#include <iostream>
using namespace std;

int main() {
    long long N;
    cout << "Enter a positive integer N: ";
    if (!(cin >> N)) return 0;
    if (N < 1) {
        cout << "N must be positive.\n";
        return 0;
    }

    long long sum = 0;
    for (long long i = 1; i <= N; ++i) {
        sum += i;
    }
    cout << "Sum of first " << N << " numbers = " << sum << '\n';
    return 0;
}
