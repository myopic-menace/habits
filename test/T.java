package app.personal.habits;
public class T { static int f=0; static void ok(String n, boolean b){ if(!b){System.out.println("FAIL "+n);f++;} }
 public static void main(String[] x){
  float[] s=BreathPlan.secondsAt(0,6f); ok("calm 4/6", Math.abs(s[0]-4)<1e-4 && Math.abs(s[2]-6)<1e-4 && s[1]==0);
  s=BreathPlan.secondsAt(1,4f); ok("box 3.75 each", Math.abs(s[0]-3.75f)<1e-4 && Math.abs(s[3]-3.75f)<1e-4);
  s=BreathPlan.secondsAt(2,3f); float sum=s[0]+s[1]+s[2]+s[3]; ok("478 cycle 20s", Math.abs(sum-20)<1e-3); ok("478 ratio", Math.abs(s[1]/s[0]-7/4f)<1e-4);
  s=BreathPlan.secondsAt(3,6f); ok("sigh 10s", Math.abs(s[0]+s[1]+s[2]-10)<1e-3);
  ok("clamp", BreathPlan.clampRate(0,20)==10 && BreathPlan.clampRate(0,5.74f)==5.5f && BreathPlan.clampRate(2,1)==2);
  ok("rate fmt", BreathPlan.rate(6).equals("6") && BreathPlan.rate(5.5f).equals("5.5"));
  ok("describe", BreathPlan.describe(BreathPlan.secondsAt(0,5.5f)).equals("In 4.4 · out 6.5"));
  ok("custom rate", BreathPlan.rateOf(new int[]{5,0,5,0})==6f);
  ok("lengths", BreathPlan.NAMES.length==5 && BreathPlan.NOTES.length==5 && BreathPlan.BEST_FOR.length==5 && BreathPlan.RATE.length==5);
  for(int i=0;i<4;i++){ float r=BreathPlan.RATE[i]; ok("default in range "+i, r>=BreathPlan.RATE_MIN[i] && r<=BreathPlan.RATE_MAX[i]); }
  System.out.println(f==0?"TESTS OK":"FAILED "+f); if(f>0) System.exit(1);
 }}
