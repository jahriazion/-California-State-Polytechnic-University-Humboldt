#include <iostream>
#include <iomanip>
using namespace std;

int main() {
    double a, b;
    cout << "Enter first number: ";
    if (!(cin >> a)) return 0;
    cout << "Enter second number: ";
    if (!(cin >> b)) return 0;

    cout << fixed << setprecision(6);
    cout << "Sum: " << (a + b) << '\n';
    cout << "Difference: " << (a - b) << '\n';
    cout << "Product: " << (a * b) << '\n';

    if (b == 0.0) {
        cout << "Quotient: undefined (division by zero)\n";
    } else {
        cout << "Quotient: " << (a / b) << '\n';
    }
    return 0;
}
