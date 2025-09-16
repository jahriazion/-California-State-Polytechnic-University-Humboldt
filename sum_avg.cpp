#include <iostream>
#include <fstream>
using namespace std;

int main() {
    ifstream in("numbers.txt");
    if (!in) { cerr << "Could not open numbers.txt\n"; return 1; }

    long long x, sum = 0, n = 0;
    while (in >> x) { sum += x; ++n; }

    if (n == 0) { cout << "No numbers found.\n"; return 0; }
    double avg = static_cast<double>(sum) / n;
    cout << "Sum = " << sum << "\n";
    cout << "Average = " << avg << "\n";
}
