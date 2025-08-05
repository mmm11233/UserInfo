import UIKit

class ProfileViewController: UIViewController {
    
    // MARK: - UI Components
    
    let mainStackView = UIStackView()
    let profileImageView = UIImageView()
    let nameLabel = UILabel()
    let followButton = UIButton(type: .system)
    let bioLabel = UILabel()
    let taggedPostsLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupMainStackView()
        setupProfileHeader()
        setupBioSection()
        setupStatsSection()
        setupTaggedPosts()
        addShowTaggedPostsButton()
    }
    
    // MARK: - Setup Main Stack
    
    func setupMainStackView() {
        mainStackView.axis = .vertical
        mainStackView.spacing = 16
        mainStackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(mainStackView)
        
        NSLayoutConstraint.activate([
            mainStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            mainStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            mainStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }
    
    // MARK: - Profile Header
    
    func setupProfileHeader() {
        profileImageView.image = UIImage(systemName: "person.crop.circle") // Use your own image
        profileImageView.contentMode = .scaleAspectFill
        profileImageView.clipsToBounds = true
        profileImageView.layer.cornerRadius = 40
        profileImageView.widthAnchor.constraint(equalToConstant: 80).isActive = true
        profileImageView.heightAnchor.constraint(equalToConstant: 80).isActive = true
        
        nameLabel.text = "Mariam"
        nameLabel.font = UIFont.boldSystemFont(ofSize: 20)
        
        followButton.setTitle("Follow", for: .normal)
        
        let headerStack = UIStackView(arrangedSubviews: [profileImageView, nameLabel, followButton])
        headerStack.axis = .horizontal
        headerStack.spacing = 16
        headerStack.alignment = .center
        
        mainStackView.addArrangedSubview(headerStack)
    }
    
    // MARK: - Bio Section
    
    func setupBioSection() {
        bioLabel.text = "iOS Beginner | EPAM Trainig Course"
        bioLabel.numberOfLines = 0
        bioLabel.textAlignment = .left
        
        mainStackView.addArrangedSubview(bioLabel)
    }
    
    // MARK: - Stats Section
    
    func setupStatsSection() {
        let followersView = makeStatView(count: "100", label: "Followers")
        let followingView = makeStatView(count: "150", label: "Following")
        let postsView = makeStatView(count: "10", label: "Posts")
        
        let statsStack = UIStackView(arrangedSubviews: [followersView, followingView, postsView])
        statsStack.axis = .horizontal
        statsStack.spacing = 30
        statsStack.distribution = .equalSpacing
        
        mainStackView.addArrangedSubview(statsStack)
    }
    
    func makeStatView(count: String, label: String) -> UIStackView {
        let countLabel = UILabel()
        countLabel.text = count
        countLabel.font = .boldSystemFont(ofSize: 16)
        
        let textLabel = UILabel()
        textLabel.text = label
        textLabel.font = .systemFont(ofSize: 14)
        
        let stack = UIStackView(arrangedSubviews: [countLabel, textLabel])
        stack.axis = .vertical
        stack.alignment = .center
        return stack
    }
    
    // MARK: - Tagged Posts Section
    
    func setupTaggedPosts() {
        taggedPostsLabel.text = "Tagged Posts"
        taggedPostsLabel.font = .systemFont(ofSize: 18)
        taggedPostsLabel.isHidden = true // Initially hidden
        
        mainStackView.addArrangedSubview(taggedPostsLabel)
    }
    
    // MARK: - Animation Button (for testing)
    
    func addShowTaggedPostsButton() {
        let showButton = UIButton(type: .system)
        showButton.setTitle("Show Tagged Posts", for: .normal)
        showButton.addTarget(self, action: #selector(showTaggedPosts), for: .touchUpInside)
        mainStackView.addArrangedSubview(showButton)
    }
    
    @objc func showTaggedPosts() {
        UIView.animate(withDuration: 0.3) {
            self.taggedPostsLabel.isHidden = false
            self.view.layoutIfNeeded()
        }
    }
}

