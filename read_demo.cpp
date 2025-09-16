#include <iostream>
#include <fstream>
#include <string>
using namespace std;

int main() {
    ifstream in1("input.txt");
    if (!in1) { cerr << "open input.txt failed\n"; return 1; }

    cout << "[Word by word]\n";
    string w;
    while (in1 >> w) cout << w << '\n';
    in1.close();

    ifstream in2("input.txt");
    cout << "\n[Line by line]\n";
    string line;
    while (getline(in2, line)) cout << line << '\n';
}
