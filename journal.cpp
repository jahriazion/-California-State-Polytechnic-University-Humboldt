#include <iostream>
#include <fstream>
#include <string>
using namespace std;

int main() {
    // Append mode so you can run multiple times and keep past entries:
    ofstream out("journal.txt", ios::app);
    if (!out) { cerr << "Could not open journal.txt\n"; return 1; }

    cout << "Enter sentences (type 'quit' on a line by itself to finish):\n";
    string line;
    while (true) {
        if (!getline(cin, line)) break;
        if (line == "quit") break;
        out << line << '\n';
    }
    out.close();

    // Now read back and print:
    ifstream in("journal.txt");
    if (!in) { cerr << "Could not re-open journal.txt\n"; return 1; }
    cout << "\n--- Journal contents ---\n";
    while (getline(in, line)) cout << line << '\n';
}
