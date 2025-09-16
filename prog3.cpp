#include<iostream>

using namespace std;

bool isPrime(int);
void reverseArray(int [], int);
void countEvens(int [], int);
int search1(int [], int);
int main(){
  //isPrime function
  int num;
  cout<<"Enter a number :";
  cin>>num;
  bool x=isPrime(num);
  if(x==1){cout<<num<<" is prime"<<endl;}
  else{cout<<num<<" is not prime"<<endl;}
  //call reverseArray function
  int arr[]={98,70,87,60,75,78,87,89,88,90};
  int s=10;
  reverseArray(arr,s);
  for(int i=0; i<s; i++)
    cout<<"arr["<<i<<"]= "<<arr[i]<<endl;

  double arr2[5];
  arr2[0]=2.2;
  arr2[1]=2.3;
  arr2[2]=.5;
  arr2[3]=.8;
  arr2[4]=.001;
  //print an array in reverse order
  for(int i=4; i>=0; i--)
    cout<<"arr2["<<i<<"]="<<arr2[i]<<endl;
  //countEvens()
  countEvens(arr,10);

  //call the search functioin and receives the pos
  int index=search1(arr,10);
  if(index==-1) cout<<"the value not found!"<<endl;
  else cout<<"the value found in the position "<<index<<endl;
}

bool isPrime(int n){
  bool isp=true;
  for(int i=n/2;i>=2;i--)
    if(n%i==0){isp=false;break;}
  return isp;
}
void reverseArray(int arr[], int size){
  int temp;
  for(int i=0; i<=(size/2); i++)
    {//swap
      temp=arr[i];
      arr[i]=arr[size-1-i];
      arr[size-1-i]=temp;
    }

}
void countEvens(int arr[], int size){
  //count how many evens in the array and print it
  int cEvens=0;
  for(int i=0; i<size; i++)
    if(arr[i]%2==0)cEvens++;

  cout<<"The count of evens= "<<cEvens<<endl;

}
int search1(int a[], int n)
{
  //this function read a value for the user and find if it is in the array, if it return -1 this means the value not found in the array, otherwise it will return the index of the value (position of the element in the array;the function return the first occurence of the value

  int svalue;
  cout<<"What is the value that you search for:";
  cin>>svalue;
  int pos=-1; //this is the index of the value
  for(int i=0; i<n; i++)
    if(a[i]==svalue){pos=i;break;}

return pos;

}
