//GLOBAL VARIABLES
Attempt[] attempts;
//Array that will store attempt objects

int[] phaseCounts = new int[4];
//creates an integer array, each position counts the how many graves for each phase 0-3

boolean showKey = false;
//hides legend initially true shows the key

int visibleAttempts = 1;
//Stores the number of attemps being displayed currently

//SETUP
void setup() {
  size(1300, 800);
  //1300 pixels wide 800 high

  String[] lines = loadStrings("Data100.csv");
  // reads the csv and each line is stored as one string in the lines array
  
  attempts = new Attempt[lines.length - 1];
  // creates an array spaces for the Attempt objects -1 removing the headings
  
  for ( int i = 1; i < lines.length; i++)
    // repeats for each data row in the csv file
  {
    String[] values = split(lines[i], ",");
    //splits the current line where there is a comma and becomes an element in the values array
    attempts[i - 1] = new Attempt(values);
    //creates a new attempt object and stores it in the array
    int p = attempts[i-1].phase;
    //Retrieves the phase stored in this object
    int slot = phaseCounts[p];
    // finds the next available gravestone position on the pillar
    phaseCounts[p] = phaseCounts[p] + 1;
    // increases the count for this phase by one

    attempts[i-1].x = 63 + p * 312 + (slot % 7) * 32;
    // calculates the graves x coordinate.
    // p * 312 pushes it to the correct pillar and slot % 7 spaces gravestones into columns 

    attempts[i - 1].y = 560 - p * 80 + (slot / 7) * 40;
    //calculates the grave's y coordinate 
    // 560 - p *80 moves the gravestones higher for each phase 
    // (slot / 7) * 40 create more rows
  }
}

//DRAW
void draw() {
  background(12, 16, 26);

  noStroke();
  
  fill(190, 190, 175, 25);
  ellipse(1080, 115, 155, 155);
  //moon outer
  fill(190, 190, 175);
  ellipse(1080, 115, 105, 105);
  //moon

  fill(24, 31, 43);
  triangle(0, 350, 220, 150, 440, 350);
  triangle(300, 350, 570, 185, 830, 350);
  triangle(720, 350, 1010, 145, 1300, 350);
  //mountains

  drawPillar(35, 485, 0);
  //pillar for phase 0
  drawPillar(347, 405, 1);
  //pillar for phase 1
  drawPillar(659, 325, 2);
  //pillar for phase 2
  drawPillar(971, 245, 3);
  //pillar for phase 3

  for (int i =0; i<visibleAttempts; i++)
  {
    attempts[i].display();
    //displays the attempts
  }

  if (!showKey)
    // checks that the legend is not visible
  {
    for (int i = 0; i< visibleAttempts; i++)
      // checks every visible gravestone
    {
      if(attempts[i].isHovered())
      {
        drawDetails(attempts[i]);
      }
    }
  }

  if (showKey) drawKey();
}

// PILLAR METHOD
void drawPillar(int x, int y, int p)
{
  stroke(42,48,61);
  strokeWeight(3);
  fill(65, 72, 88);
  //pillar colour

  rect(x, y, 255, 780-y);
  // body of the pillar
  // calcs the pillar height from the top position to the bottom

  stroke(102, 111, 128);
  strokeWeight(1);
  
  //line on the pillars 
  for (int j=y+38; j < 780; j = j+47)
  {
    line(x+5, j, x+250, j);
    // draws a horizontal line every 47 pixels
  }

  noStroke();
  fill(151, 165, 184);
  //selects a lighter colour
  rect(x - 6, y, 267, 15);
  //draw the platform ledge
  // x - 6 makes it extend beyond the pillar

  fill(235, 220, 185);
  //selects white
  textAlign(CENTER);
  //centres the text
  textSize(21);
  //sets the phase heading size
  text("PHASE " + p, x + 127, y - 26);
  //displays the phase number

  fill(207, 213, 223);
  //selects pale grey
  textSize(12);
  //sets a smaller font size
  text(phaseCounts[p] + " attempts", x + 127, y + 47);
    // so it does not overlap the gravestones
}

//DETAILS METHOD
void drawDetails(Attempt a)
{
  fill(43, 52, 68);
  stroke(168, 148, 112);
  strokeWeight(2);
  rect(30, 25, 1235, 112);
  //draws the details panel

  fill(235, 220, 185);
  textAlign(LEFT);
  textSize(17);
  text("ATTEMPT DETAILS", 50, 53);
  //panel heading

  fill(255);
  textAlign(LEFT);
  textSize(15);
  //sets the first lines text size
  text("Attempt " + a.number + "    Phase " + a.phase + "    " + a.result, 50, 78);
  // reads the objects number, phase and result
  text("Cause: " + a.cause + "    Resurrections: " + a.resurrections, 50, 101);
  // displays the cause and resurrection count
  text("Focus: " + a.focus + "    Applied: " + a.applied +
    "    Furthest phase: Phase " + a.furthest, 50, 124);
  // displays the improvement and applied result and the furthest phase
}

//KEYBOARD CONTROLS
void keyPressed()
{
  if (key == 'k' || key =='K') {showKey = !showKey;}
  //checks for lowercase or uppercase K
  //reverses the boolean showing or hiding legend
  if(key == CODED && keyCode == RIGHT && visibleAttempts < attempts.length)
  {
    visibleAttempts++;
  }
  // checks whether Right arrow was pressed and if theres more attempts are available
  //increase visible attempts by one
  if ( key == CODED && keyCode == LEFT && visibleAttempts > 1 )
  {
    visibleAttempts--;
  }
  //checks whether is left was pressed and decreases visibleattempts by 1 without going below 1
  if (key == 'a' || key == 'A')
  {
    visibleAttempts = attempts.length;
  }
  //checks for A and sets visibleattempts to the total number of loaded objects
}

//LEGEND METHOD
void drawKey()
{
  fill(43, 52, 68);
  stroke(168, 148, 112);
  strokeWeight(2);
  rect(215, 130, 865, 560);
  //main legend pannel

  fill(255);
  textAlign(LEFT);
  textSize(26);
  text("Visualisation Key", 250, 175);

  textSize(15);
  text("One gravestone = one attempt. Pillar = phase where it ended.", 250, 211);
  // explains the meaning of the gravestone and pillars

  text("Gravestone colour = how well the improvement focus was applied:",250,244);
  // explains the colours of the grave

  fill(105, 202, 147);
  //selects green
  rect(259, 263, 18, 18);
  // green square
  fill(255);
  //white text
  text("Good", 286, 277);
  // labels green as good

  fill(240, 199, 101);
  // yellow square
  rect(404,263,18,18);
  // draws yellow square
  fill(255);
  //selects white
  text("Partial", 431, 277);
  // labels yellow as Partial

  fill(228, 117, 111);
  //red
  rect(557, 263, 18, 18);
  //red square
  fill(255);
  //white
  text("Poor", 584, 277);
  //red as Poor

  fill(215, 221, 232);
  //  pale grey text
  //explains that no pink dots means zero resurrections
  text("Pink dots beside a grave = 1 or 2 resurrections used; no dots = 0.", 250, 318);
  //explains all four gold mark values
  text("Gold marks below a grave = furthest phase reached: 1 = Phase 0, 2 = Phase 1, 3 = Phase 2, 4 = Phase 3.", 250, 347);
  //explains the gold progress marks
  text("Engraved symbols on the gravestone represent the cause of death.", 250, 376);
  // explains the cause-of-death engravings

  textSize(18);

  fill(255);
  //Selects white
  text("Cause engravings", 250, 444);
  //subheading

  textSize(14);
  fill(229, 234, 242);

  text("X  missed deflection     V  failed Mikiri     >  missed dodge", 250, 473);
  //explains the first three cause symbols
  text("~  failed sweep counter     Z  lightning reversal", 250, 503);
  //explains the sweep and lightning symbols
  text("#  posture broken     ?  other/unknown     -  N/A", 250, 533);
  //explains the remaining cause symbols
  text("Hover = full details including improvement focus and result", 250, 575);
  //explains hover interaction
  text("K = hide key     LEFT/RIGHT = timeline     A = all attempts", 250, 642);
  //explains the keyboard controls
}

//ATTEMPT CLASS
class Attempt
  // defines Attempt class
{
  int number;
  // stores the attempt number

  int phase;
  // stores the phase where the attempt ended

  String result;
  // stores defeat or victory

  String cause;
  // stores the causes of death

  int resurrections;
  //stores the amount of times resurrections has been used

  String focus;
  //stores the improvement focus

  String applied;
  //stores whether applied focus was good, partial, poor

  int furthest;
  //Stores the furthest phase reached

  float x;
  // stores the gravestone x coordinate

  float y;
  // stores the gravestone y coordinate

  //CONSTRUCTOR TO INITIALISE OBJECT
  Attempt(String[] values)
    // values contains one csv row split into individual strings
  {
    number = int(values[0]);
    // attempt number it converts first csv value into an integer
    
    if (values[1].equals("Phase 0")) phase = 0;
    //checks whether the phase text equals "phase 0"
    else if (values[1].equals("Phase 1")) phase = 1;
    // store 1 when the text is "phase 1"
    else if (values[1].equals("Phase 2")) phase = 2;
    // stores 2 when the text is "phase 2"
    else phase = 3;
    // stores 3 if none

    result = values[2];
    cause = values[3];
    resurrections = int(values[4]);
    focus = values[5];
    applied = values[6];

    // converts "Phase 0", "Phase 1", etc into the correct number
    if (values[7].equals("Phase 0")) furthest = 0;
    else if (values[7].equals("Phase 1")) furthest = 1;
    else if (values[7].equals("Phase 2")) furthest = 2;
    else furthest = 3;
  }
  
  // DISPLAY METHOD FOR GRAVESTONE
  void display()
  {
    if (applied.equals("Good")) fill(75, 145, 105);
    // green when applied is good
    else if (applied.equals("Partial")) fill(205, 160, 65);
    // yellow when applied is partial
    else if (applied.equals("Poor")) fill(165, 75, 70);
    // red when applied is poor
    else fill(167, 167, 167);

    strokeWeight(1);
    stroke(29, 38, 52);
    ellipse(x, y - 10, 21, 21);
    rect(x - 10, y - 10, 20, 19);
    //draws gravestone shape

    fill(235,225,205);
    textAlign(CENTER, CENTER);
    //centres the engraved symbol
    textSize(12);
    //sets the text size of the engraving

    if (cause.equals("Missed deflection")) text ("X", x, y+2);
    //Displays X for a missed deflection
    else if (cause.equals("Failed Mikiri Counter")) text("V", x, y+2);
    //Displays V for a failed Mikiri Counter
    else if (cause.equals("Missed dodge")) text(">", x, y+2);
    // displays > for a missed dodge
    else if (cause.equals("Failed sweep counter")) text("~", x, y+2);
    // displays ~ for a failed sweep counter
    else if (cause.equals("Failed lightning reversal")) text("Z", x, y + 2);
    //displays Z for failed lightning reversal.
    else if (cause.equals("Posture broken")) text("#", x, y+2);
    //displays # when posture was broken
    else if (cause.equals("Other/unknown")) text("?", x, y+2);
    //Displays ? for an unknown cause
    else text("-", x, y+2);

    // progress marks
    fill(255, 229, 137);
    //repeats once for each gold mark 
    // Phase 0 = 1 mark, Phase 1 = 2 marks, Phase 2 = 3 marks, Phase 3 = 4 marks
    for (int i=0; i <= furthest; i++)
      // repeats according to the furthest phase
    {
      rect(x-10+i*5, y +12, 4, 3);
      // position each gold mark 
    }
    
    //RESURRECTIONS DOTS
    fill(250, 94, 97);
    for (int i = 0; i< resurrections; i++)
    {
      circle(x+14, y-14+i*9, 5);
      // i*9 spaces each dot vertically
    }

    //hover highlight
    if (isHovered())
    {
      noFill();
      stroke(255,237,159);
      // yellow outline
      strokeWeight(2);
      circle(x, y-8,34);
      //draws a larger circle around the selected gravestone
    }
  }

  // CHECKS MOUSE POSITION WHEN HOVERING
  boolean isHovered()
  {
    return mouseX > x - 14 && mouseX < x + 14 &&
      mouseY > y - 22 && mouseY < y + 15;
    // checks whether the mouse is inside the area around the gravestone
  }
}
