void setup() {
  Serial.begin(9600);
  Serial.println("millis, Value");
  
  pinMode(9, OUTPUT); 
}
void loop() {
  int sensorValue = analogRead(A1);
  if (millis() < 10000);{
    tone(9, 50, 100);
    Serial.println(millis());
    
    Serial.println(',');
    Serial.println(sensorValue);
    delay(1);
   
  }
  delay(1);
}
