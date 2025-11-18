#include<bits/stdc++.h>
using namespace std;
int main()
{
    int n1,n2,n;
    cin>>n1>>n2;
    n = n1 + n2;
    int arr1[n1];
    int arr2[n2];
    int mergeArray[n];
    string name1[n1];
    string name2[n2];
    string name[n];
    string nam;
    for(int i = 0 ;i < n1; i++)
    {
        cin>>arr1[i];
        mergeArray[i]=arr1[i];
        cin>>nam;
        name1[i] = nam;
        name[i] = name1[i];
        n = i;
    } 
    n = n + 1;
    for(int i = 0;i < n2; i++)
    {
        cin>>arr2[i];
        mergeArray[n] = arr2[i];
        cin>>nam;
        name2[i] = nam;
        name[n] = name2[i];
        n++;
    }
    for(int i = 0; i < n;i++)
    {
        cout<<mergeArray[i]<<" ";
    }
    cout<<endl;
    for(int i = 0; i < n;i++)
    {
        cout<<name[i]<<" ";
    }
    cout<<endl;
    return 0;
}