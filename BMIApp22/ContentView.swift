//
//  ContentView.swift
//  BMIApp22
//
//  Created by USER922-22 on 22/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State var weight = ""
    @State var height = ""
    
    @State var result:Double = 0
    @State var resultText = ""
    
    func CalBMI(){
        let w = Double(weight) ?? 0
        let h = Double(height) ?? 0
        var hm:Double = 0
        hm = h/100
        
        result = w/(hm*hm)
        if(result < 18.5){
            resultText = "ผอม"
        }else if(result <= 22.99){
            resultText = "ปกติ"
        }else if(result <= 24.99){
            resultText = "ท้วม"
        }else if(result <= 29.99){
            resultText = "อ่วน"
        }else if(result <= 39.99){
            resultText = "อ่วนมาก"
        }else if(result <= 40){
            resultText = "อ่วนมากๆ"
        }
    }
    
    var body: some View {
        ZStack{
            LinearGradient(colors:[.blue,.pink],startPoint:.top,endPoint:.bottom)
                .ignoresSafeArea()
            VStack {
                Text("BMI Calculator")
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("คำนวนดัชนีมวลกาย")
                    .foregroundStyle(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                HStack{
                    Text("น้ำหนัก (kg)")
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกน้ำหนัก" , text: $weight)
                        .padding()
                        .background(.white)
                        .cornerRadius(12)
                }
                HStack{
                    Text("ส่วนสูง (cm)")
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกส่วนสูง" , text: $height)
                        .padding()
                        .background(.white)
                        .cornerRadius(12)
                }
                Button(action: {
                    CalBMI()
                }, label: {
                    Text("คำนวน BMI")
                        .padding()
                        .frame(maxWidth: .infinity)
                }).buttonStyle(.borderedProminent)
                
                VStack{
                    Text("ผลลัพธ์")
                        .foregroundStyle(.white)
                    Text("\(result)")
                        .foregroundStyle(.white)
                        .font(.title)
                    Text("\(resultText)")
                        .foregroundStyle(.white)
                        .font(.title)
                }
                .padding()
                .background(.cyan)
                .cornerRadius(12)
                VStack{
                    Text("เกณฑ์การแปรผล")
                        .foregroundStyle(.white)
                        .font(.title2)
                        .fontWeight(.semibold)
                    HStack{
                        VStack(alignment: .leading) {
                            Text("< 18.5")
                                .foregroundStyle(.white)
                            Text("18.5 22.99")
                                .foregroundStyle(.white)
                            Text("23 24.99")
                                .foregroundStyle(.white)
                            Text("25 29.99")
                                .foregroundStyle(.white)
                            Text("30 39.99")
                                .foregroundStyle(.white)
                            Text(">40")
                                .foregroundStyle(.white)
                        }
                        VStack(alignment: .leading) {
                            Text("ผอม")
                                .foregroundStyle(.white)
                            Text("ปกติ")
                                .foregroundStyle(.white)
                            Text("ท้วม")
                                .foregroundStyle(.white)
                            Text("อ้วน")
                                .foregroundStyle(.white)
                            Text("อ้วนมาก")
                                .foregroundStyle(.white)
                            Text("อ้วนมากๆ")
                                .foregroundStyle(.white)
                        }
                        VStack (alignment: .leading) {
                            Text("+")
                                .foregroundStyle(.white)
                            Text("น้อย")
                                .foregroundStyle(.white)
                            Text("+")
                                .foregroundStyle(.white)
                            Text("++")
                                .foregroundStyle(.white)
                            Text("+++")
                                .foregroundStyle(.white)
                            Text("++++")
                                .foregroundStyle(.white)
                            }
                        }
                    }.padding()
                        .frame(width: 350)
                        .background(.white.opacity(0.5))
                        .cornerRadius(13)
                }.padding()
        }
    }
}
#Preview {
    ContentView()
}
