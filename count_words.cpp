#include <iostream>
#include <fstream>
#include <string>
using namespace std;

int main() {
    ifstream in("words.txt");
    if (!in) { cerr << "Could not open words.txt\n"; return 1; }

    string w; long long cnt = 0;
    while (in >> w) ++cnt;

    cout << "Word count = " << cnt << "\n";
}
