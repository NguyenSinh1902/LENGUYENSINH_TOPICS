#include <stdio.h>
#include <stdbool.h>
#include <math.h>

#define MAX 100

// Khai báo nguyên mẫu hàm
void inputArray(int arr[], int *n);
void outputArray(int arr[], int n);
void sortDescending(int arr[], int n);
bool allOdd(int arr[], int n);
int countOccurrences(int arr[], int n, int x);
bool isPrime(int num);
void displayPrimes(int arr[], int n);

int main() {
    int arr[MAX];
    int n = 0;
    int choice;
    int running = 1;

    do {
        printf("\n===== MENU =====\n");
        printf("1. Nhap mang\n");
        printf("2. Xuat mang\n");
        printf("3. Sap xep giam dan\n");
        printf("4. Kiem tra tat ca la so le\n");
        printf("5. Tim kiem gia tri\n");
        printf("6. Hien thi so nguyen to\n");
        printf("7. Thoat\n");
        printf("Chon chuc nang: ");
        scanf("%d", &choice);

        switch (choice) {
            case 1:
                inputArray(arr, &n);
                break;
            case 2:
                outputArray(arr, n);
                break;
            case 3:
                sortDescending(arr, n);
                printf("Mang sau khi sap xep giam dan:\n");
                outputArray(arr, n);
                break;
            case 4:
                if (allOdd(arr, n))
                    printf("Tat ca cac phan tu deu la so le.\n");
                else
                    printf("Mang co phan tu chan.\n");
                break;
            case 5: {
                int x;
                printf("Nhap gia tri can tim: ");
                scanf("%d", &x);
                int count = countOccurrences(arr, n, x);
                if (count > 0)
                    printf("Gia tri %d xuat hien %d lan trong mang.\n", x, count);
                else
                    printf("Khong tim thay %d trong mang.\n", x);
                break;
            }
            case 6:
                printf("Cac so nguyen to trong mang:\n");
                displayPrimes(arr, n);
                break;
            case 7: {
                    running = 0; // Thoát luôn
                    break;
            }
            default:
                printf("Lua chon khong hop le. Vui long thu lai.\n");
        }
    } while (running);

    printf("Chuong trinh da ket thuc.\n");
    return 0;
}

// Nhap mang
void inputArray(int arr[], int *n) {
    do {
        printf("Nhap so luong phan tu (1-%d): ", MAX);
        scanf("%d", n);
    } while (*n < 1 || *n > MAX);

    for (int i = 0; i < *n; i++) {
        printf("arr[%d] = ", i);
        scanf("%d", &arr[i]);
    }
}

// Xuat mang
void outputArray(int arr[], int n) {
    for (int i = 0; i < n; i++) {
        printf("%d ", arr[i]);
    }
    printf("\n");
}

// Sap xep giam dan
void sortDescending(int arr[], int n) {
    for (int i = 0; i < n - 1; i++) {
        for (int j = i + 1; j < n; j++) {
            if (arr[i] < arr[j]) {
                int temp = arr[i];
                arr[i] = arr[j];
                arr[j] = temp;
            }
        }
    }
}

// Kiem tra tat ca la so le
bool allOdd(int arr[], int n) {
    for (int i = 0; i < n; i++) {
        if (arr[i] % 2 == 0) return false;
    }
    return true;
}

// Tim kiem gia tri
int countOccurrences(int arr[], int n, int x) {
    int count = 0;
    for (int i = 0; i < n; i++) {
        if (arr[i] == x) count++;
    }
    return count;
}

// Kiem tra so nguyen to
bool isPrime(int num) {
    if (num < 2) return false;
    for (int i = 2; i <= sqrt(num); i++) {
        if (num % i == 0) return false;
    }
    return true;
}

// Hien thi so nguyen to
void displayPrimes(int arr[], int n) {
    for (int i = 0; i < n; i++) {
        if (isPrime(arr[i])) {
            printf("%d ", arr[i]);
        }
    }
    printf("\n");
}
