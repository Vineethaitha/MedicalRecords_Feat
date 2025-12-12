//
//  RecordListViewController.swift
//  MedicalRecords_Feat
//
//  Created by admin0 on 12/12/25.
//

import UIKit

class RecordListViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    
    var folderName: String = ""
    var folderFiles: [MedicalFile] = []

    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        let nib = UINib(nibName: "RecordListCell", bundle: nil)
        tableView.register(nib, forCellReuseIdentifier: "RecordListCell")
    }


    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

extension RecordListViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return folderFiles.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: "RecordListCell",
            for: indexPath
        ) as! RecordListCell
        let file = folderFiles[indexPath.row]
        cell.titleLabel.text = file.title
        cell.hospitalLabel.text = file.hospital
        cell.dateLabel.text = "Added  " + file.date
        cell.thumbnailView.image = file.thumbnail
        return cell
    }
}

