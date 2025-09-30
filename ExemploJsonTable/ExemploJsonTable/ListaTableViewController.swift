//
//  ListaTableViewController.swift
//  ExemploJsonTable
//
//  Created by Usuário Convidado on 29/09/25.
//

import UIKit

class ListaTableViewController: UITableViewController {
    
    var app:App!=nil
    var aplicativoArray = [Aplicativo]()

    override func viewDidLoad() {
        super.viewDidLoad()
        loadJson()

    }
    
    func loadJson(){
        let jsonUrlString = "https://itunes.apple.com/br/rss/topfreeapplications/limit=10/json"
        let url = URL(string: jsonUrlString)
           
        URLSession.shared.dataTask(with: url!) { data, response, erro in
            guard let data = data else {return}
            do{
                self.app = try JSONDecoder().decode(App.self, from: data)
                var indice = 0
                var aplicativos = self.app.feed.entry
                while (indice <= aplicativos.count-1){
                    var objApp=Aplicativo()
                    objApp.nome = aplicativos[indice].name.label
                    objApp.categoria = aplicativos[indice].category.attributes.label
                    self.aplicativoArray.append(objApp)
                    indice+=1
                }
                DispatchQueue.main.sync {
                    self.tableView.reloadData()
                }
                
                print(self.app.feed.entry[0].name.label)
            }catch let jsonError{
                print("Erro de serializacao", jsonError)
            }
        }
        .resume()
    }

    // MARK: - Table view data source

    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return aplicativoArray.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "reuseIdentifier", for: indexPath)

        cell.textLabel?.text = aplicativoArray[indexPath.row].nome
        cell.detailTextLabel?.text = aplicativoArray[indexPath.row].categoria
        return cell

    }
    

    /*
    // Override to support conditional editing of the table view.
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the specified item to be editable.
        return true
    }
    */

    /*
    // Override to support editing the table view.
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            // Delete the row from the data source
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
        }    
    }
    */

    /*
    // Override to support rearranging the table view.
    override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to: IndexPath) {

    }
    */

    /*
    // Override to support conditional rearranging of the table view.
    override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the item to be re-orderable.
        return true
    }
    */

    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}
