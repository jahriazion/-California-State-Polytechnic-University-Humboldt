#include <iostream>
using namespace std;

int main() {
    long long n;
    cout << "Enter an integer: ";
    if (!(cin >> n)) return 0;

    if (n % 2 == 0) {
        cout << n << " is even\n";
    } else {
        cout << n << " is odd\n";
    }
    return 0;
}
