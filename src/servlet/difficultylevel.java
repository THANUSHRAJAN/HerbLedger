package servlet;
import java.math.BigInteger;


public class difficultylevel {
	
	  public static void main(String[] args)  {
	String difficultyTargetHex = "0000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF";

    
    BigInteger difficultyTarget = new BigInteger(difficultyTargetHex, 16);

    
    double difficultyLevel = calculateDifficultyLevel(difficultyTarget);

    
    System.out.println("Difficulty Level: " + difficultyLevel);
	  }

public static double calculateDifficultyLevel(BigInteger difficultyTarget) {
    
    BigInteger referenceDifficultyTarget = new BigInteger("00000000FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF", 16);

    
    double difficultyRatio = referenceDifficultyTarget.doubleValue() / difficultyTarget.doubleValue();

    
    return difficultyRatio;
}}