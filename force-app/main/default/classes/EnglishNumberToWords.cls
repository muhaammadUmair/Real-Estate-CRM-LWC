public class EnglishNumberToWords {
    
   static final String[] tensNames = new String[] {'',' ten',' twenty',' thirty',' forty',' fifty',' sixty',' seventy',' eighty',' ninety'};

   static final String[] numNames = new String[] { '',' one',' two',' three',' four',' five',' six',' seven',' eight',' nine',' ten',' eleven',' twelve',' thirteen',' fourteen',' fifteen',' sixteen',' seventeen',' eighteen',' nineteen'};

  public EnglishNumberToWords() {}

  public static String convertLessThanOneThousand(integer number1) {
    String soFar;

    if (math.mod(number1,100) < 20){
      soFar = numNames[math.mod(number1,100)];
      number1 /= 100;
    }
    else {
      soFar = numNames[math.mod(number1,10)];
      number1 /= 10;

      soFar = tensNames[math.mod(number1,10)] + soFar;
      number1 /= 10;
    }
    if (number1 == 0) return soFar;
    return numNames[number1] + ' hundred' + soFar;
  }


  public static String convert(long number1) {
    // 0 to 999 999 999 999
    if (number1 == 0) { return 'zero'; }

    //String snumber1 = Long.toString(number1);
      String snumber1 = String.valueof(number1);

    // XXXnnnnnnnnn
   Integer billions = Integer.valueof(snumber1.substring(0,3));
    Integer millions  = Integer.valueof(snumber1.substring(3,6));
    Integer hundredThousands = Integer.valueof(snumber1.substring(6,9));
    Integer thousands = Integer.valueof(snumber1.substring(9,12));

    String tradBillions;
    switch on billions {
    when 0{
      tradBillions = '';
      }
    when 1 {
      tradBillions = convertLessThanOneThousand(billions)
      + ' billion ';
      }
    when else {
      tradBillions = convertLessThanOneThousand(billions)
      + ' billion ';
}
    }
    String result =  tradBillions;

    String tradMillions;
    switch on millions {
    when 0{
      tradMillions = '';
      }
    when 1 {
      tradMillions = convertLessThanOneThousand(millions)
         + ' million ';
      }
    when else {
      tradMillions = convertLessThanOneThousand(millions)
         + ' million ';
}
    }
    result =  result + tradMillions;

    String tradHundredThousands;
    switch on hundredThousands {
    when 0 {
      tradHundredThousands = '';
      }
    when 1 {
      tradHundredThousands = 'one thousand ';
      }
    when else{
      tradHundredThousands = convertLessThanOneThousand(hundredThousands)
         + ' thousand ';
}    
}
    result =  result + tradHundredThousands;

    String tradThousand;
    tradThousand = convertLessThanOneThousand(thousands);
    result =  result + tradThousand;

    // remove extra spaces!
    return result.replaceAll('^\\s+', '').replaceAll('\\b\\s{2,}\\b', ' ');
  }

}