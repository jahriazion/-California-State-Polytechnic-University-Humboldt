#include <iostream>
#include <fstream>
using namespace std;

int main() {
    ofstream file("info.txt");  // creates info.txt in same folder

    if (!file) {
        cout << "Error opening file!" << endl;
        return 1;
    }

    file << "Name: Jahria" << endl;
    file << "Age: 26" << endl;
    file << "Favorite Hobby: Gaming" << endl;

    file.close();
    cout << "Data written to info.txt successfully." << endl;

    return 0;
}
