//
//  RecordManagerViewController.swift
//  MedicalRecords_Feat
//
//  Created by admin0 on 12/12/25.
//

import UIKit

class RecordManagerViewController: UIViewController {

    @IBOutlet weak var searchBarView: UISearchBar!
    
    @IBOutlet weak var collectionView: UICollectionView!
    
    @IBOutlet weak var addButton: UIButton!
    
    
    let folders: [RecordFolder] = [
        RecordFolder(name: "Reports", icon: UIImage(systemName: "folder.fill")),
        RecordFolder(name: "Prescriptions", icon: UIImage(systemName: "pills.fill")),
        RecordFolder(name: "Vaccinations", icon: UIImage(systemName: "bandage.fill"))
    ]


    let filesByFolder: [String: [MedicalFile]] = [

        "Reports": [
            MedicalFile(title: "CT Chest Scan",
                        hospital: "Dr. Raj Kumar's Clinic",
                        date: "25 Aug 2025",
                        thumbnail: UIImage(named: "testImage"),
                        pdfURL: nil),

            MedicalFile(title: "Blood Test Report",
                        hospital: "Apollo Diagnostics",
                        date: "25 Aug 2025",
                        thumbnail: UIImage(named: "testImage"),
                        pdfURL: nil),

            MedicalFile(title: "MRI – Brain",
                        hospital: "City Neuro Hospital",
                        date: "25 Aug 2025",
                        thumbnail: UIImage(named: "testImage"),
                        pdfURL: nil)
        ],

        "Prescriptions": [
            MedicalFile(title: "Prescription – Feb 2025",
                        hospital: "MedLife Clinic",
                        date: "15 Feb 2025",
                        thumbnail: UIImage(named: "testImage"),
                        pdfURL: nil)
        ],

        "Vaccinations": [
            MedicalFile(title: "Polio Vaccine",
                        hospital: "Sunrise Diagnostics",
                        date: "20 Mar 2025",
                        thumbnail: UIImage(named: "testImage"),
                        pdfURL: nil)
        ]
    ]





    override func viewDidLoad() {
        super.viewDidLoad()
        
        collectionView.dataSource = self
        collectionView.delegate = self

        let nib = UINib(nibName: "RecordCardCell", bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: "RecordCardCell")
        // Do any additional setup after loading the view.
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let folder = folders[indexPath.item]

        let vc = RecordListViewController(nibName: "RecordListViewController", bundle: nil)

        vc.folderName = folder.name
        vc.folderFiles = filesByFolder[folder.name] ?? []

        navigationController?.pushViewController(vc, animated: true)
    }
    
}

extension RecordManagerViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return folders.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "RecordCardCell",
            for: indexPath
        ) as! RecordCardCell

        let folder = folders[indexPath.item]
        cell.configure(with: folder)

        return cell
    }

    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (collectionView.bounds.width - 24) / 2
        return CGSize(width: width, height: 160)
    }
}

