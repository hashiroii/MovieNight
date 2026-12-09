import UIKit

final class SearchViewController: UIViewController {

    @IBOutlet private weak var searchBar: UISearchBar!
    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var loadingIndicator: UIActivityIndicatorView!
    @IBOutlet private weak var messageLabel: UILabel!

    private enum State {
        case idle
        case loading
        case loaded([Movie])
        case empty
        case error(Error)
    }

    private let movieService: MovieServicing = TMDBMovieService()
    private var movies: [Movie] = []
    private var lastQuery = ""

    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        searchBar.delegate = self
        render(.idle)
    }

    private func search(for query: String) {
        lastQuery = query
        render(.loading)
        movieService.searchMovies(query: query) { [weak self] result in
            DispatchQueue.main.async {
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

extension SearchViewController: UITableViewDelegate {

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let movie = movies[indexPath.row]
        let storyboard = UIStoryboard(name: "MovieDetail", bundle: nil)
        let detailVC = storyboard.instantiateViewController(identifier: "MovieDetailViewController") { coder in
            MovieDetailViewController(coder: coder, movie: movie)
        }
        navigationController?.pushViewController(detailVC, animated: true)
    }
}

extension SearchViewController: UISearchBarDelegate {

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        let query = (searchBar.text ?? "").trimmingCharacters(in: .whitespaces)
        guard !query.isEmpty else { return }
        searchBar.resignFirstResponder()
        search(for: query)
    }
}
