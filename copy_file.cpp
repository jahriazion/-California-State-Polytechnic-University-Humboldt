#include <iostream>
#include <fstream>
#include <string>
using namespace std;

int main() {
    ifstream in("input.txt");
    ofstream out("backup.txt");
    if (!in || !out) { cerr << "Error opening file(s)\n"; return 1; }

    string line;
    while (getline(in, line)) out << line << '\n';

    cout << "Copied input.txt -> backup.txt\n";
}
