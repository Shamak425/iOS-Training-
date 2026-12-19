import UIKit

class ReminderListViewController: UICollectionViewController {
    //used to give new name to existing data type
    //used to manage the data displayed inside the collection view
    typealias DataSource = UICollectionViewDiffableDataSource<Int,String>
    //which section exists, which item exist in each section
    typealias Snapshot = NSDiffableDataSourceSnapshot<Int, String>
    
    var datasource: DataSource?
    
    //lifecycle method of view
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let listLayout = listLayout()
        collectionView.collectionViewLayout = listLayout
        
        //a collection view contains multiple cells
        //used to register a cell
        let cellRegistration = UICollectionView.CellRegistration{
            //cell config                     where cell should be present    unique id
            (cell: UICollectionViewListCell, indexPath: IndexPath, itemIdentifier: String) in
            let reminder = Reminder.sampleData[indexPath.item]
            //content config
            var contentConfiguration = cell.defaultContentConfiguration()
            contentConfiguration.text = reminder.title
            cell.contentConfiguration = contentConfiguration
        }
        
        //creating datasource
        datasource = DataSource(collectionView: collectionView){
            (collectionView: UICollectionView,indexPath: IndexPath,itemIdentifier: String)in
            return collectionView.dequeueConfiguredReusableCell(
                using: cellRegistration, for: indexPath, item: itemIdentifier)
        }
        
        var snapshot = Snapshot()
        snapshot.appendSections([0])
//        var reminderTitle = [String]()
//        for reminder in Reminder.sampleData{
//            reminderTitle.append(reminder.title)
//        }
//        snapshot.appendItems(reminderTitle)
        snapshot.appendItems(Reminder.sampleData.map{$0.title})
        datasource?.apply(snapshot)
        
        collectionView.dataSource = datasource
    }
    
    
    //creates a new list congiguration variable with grouped apperance
    private func listLayout()-> UICollectionViewCompositionalLayout{
        var listConfiguration = UICollectionLayoutListConfiguration(appearance: .grouped)
        listConfiguration.showsSeparators = false
        listConfiguration.backgroundColor = .clear
        
        return UICollectionViewCompositionalLayout.list(using: listConfiguration)
    }


}

