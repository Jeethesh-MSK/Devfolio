package com.hsbc.app;

import java.util.Scanner;

public class SlmpleCalc {
    public void main(String[] args) {
        System.out.print("enter fitst number");
        Scanner sc = new Scanner(System.in);
        int a = sc.nextInt();
        System.out.print("enter 2nd number");

        int b = sc.nextInt();


        int c = a/b;
        System.out.println("quoatient : "+c);

    }
}
