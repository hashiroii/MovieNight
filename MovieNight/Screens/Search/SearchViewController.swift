import UIKit

final class SearchViewController: UIViewController {

    @IBOutlet private weak var searchBar: UISearchBar!
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var loadingIndicator: UIActivityIndicatorView!
    @IBOutlet private weak var messageLabel: UILabel!
    @IBOutlet private weak var sectionLabel: UILabel!

    private enum State {
        case idle
        case loading
        case loaded([Movie])
        case empty
        case error(Error)
    }

    private let movieService: MovieServicing = TMDBMovieService()
    private var movies: [Movie] = []
    private var popularMovies: [Movie] = []
    private var lastQuery = ""
    private var pendingSearch: DispatchWorkItem?

    /// Set when a room is choosing a movie: tapping a movie gives it back instead of opening its page.
    private let onPick: ((Movie) -> Void)?

    // MARK: - Lifecycle

    init?(coder: NSCoder, onPick: @escaping (Movie) -> Void) {
        self.onPick = onPick
        super.init(coder: coder)
    }

    required init?(coder: NSCoder) {
        onPick = nil
        super.init(coder: coder)
    }

    static func makePicker(onPick: @escaping (Movie) -> Void) -> SearchViewController {
        let storyboard = UIStoryboard(name: "Search", bundle: nil)
        let picker = storyboard.instantiateViewController(identifier: "SearchViewController") { coder in
            SearchViewController(coder: coder, onPick: onPick)
        }
        picker.title = "Choose a Movie"
        return picker
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        searchBar.delegate = self
        loadPopular()
    }

    // MARK: - Data

    private func loadPopular() {
        sectionLabel.text = "POPULAR"
        render(.loading)
        movieService.fetchPopularMovies { [weak self] result in
            DispatchQueue.main.async {
                guard let self, self.searchBar.text?.isEmpty ?? true else { return }
                switch result {
                case .success(let movies):
                    self.popularMovies = movies
                    self.render(.loaded(movies))
                case .failure:
                    self.render(.idle)
                }
            }
        }
    }

    private func search(for query: String) {
        lastQuery = query
        sectionLabel.text = "RESULTS"
        render(.loading)
        movieService.searchMovies(query: query) { [weak self] result in
            DispatchQueue.main.async {
                guard query == self?.lastQuery else { return }
                switch result {
                case .success(let movies):
                    self?.render(movies.isEmpty ? .empty : .loaded(movies))
                case .failure(let error):
                    self?.render(.error(error))
                }
            }
        }
    }

    private func render(_ state: State) {
        loadingIndicator.stopAnimating()
        messageLabel.isHidden = true
        movies = []

        switch state {
        case .idle:
            messageLabel.text = "Search for a movie by its title"
            messageLabel.isHidden = false
        case .loading:
            loadingIndicator.startAnimating()
        case .loaded(let movies):
            self.movies = movies
        case .empty:
            messageLabel.text = "No movies found for \"\(lastQuery)\""
            messageLabel.isHidden = false
        case .error(let error):
            showError(error)
        }

        tableView.reloadData()
    }

    private func showError(_ error: Error) {
        let alert = UIAlertController(title: "Couldn't load movies",
                                      message: error.localizedDescription,
                                      preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        alert.addAction(UIAlertAction(title: "Retry", style: .default) { [weak self] _ in
            guard let self else { return }
            self.search(for: self.lastQuery)
        })
        present(alert, animated: true)
    }
}

// MARK: - UITableViewDataSource
extension SearchViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        movies.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "MovieCell", for: indexPath) as! MovieCell
        cell.configure(with: movies[indexPath.row])
        return cell
    }
}

// MARK: - UITableViewDelegate
extension SearchViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let movie = movies[indexPath.row]
        if let onPick {
            onPick(movie)
            return
        }
        let storyboard = UIStoryboard(name: "MovieDetail", bundle: nil)
        let detailVC = storyboard.instantiateViewController(identifier: "MovieDetailViewController") { coder in
            MovieDetailViewController(coder: coder, movie: movie)
        }
        navigationController?.pushViewController(detailVC, animated: true)
    }
}

// MARK: - UISearchBarDelegate
extension SearchViewController: UISearchBarDelegate {

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        pendingSearch?.cancel()
        let query = searchText.trimmingCharacters(in: .whitespaces)
        guard !query.isEmpty else {
            lastQuery = ""
            sectionLabel.text = "POPULAR"
            render(popularMovies.isEmpty ? .idle : .loaded(popularMovies))
            return
        }
        let work = DispatchWorkItem { [weak self] in
            self?.search(for: query)
        }
        pendingSearch = work
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4, execute: work)
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        let query = (searchBar.text ?? "").trimmingCharacters(in: .whitespaces)
        guard !query.isEmpty else { return }
        searchBar.resignFirstResponder()
        pendingSearch?.cancel()
        search(for: query)
    }
}
