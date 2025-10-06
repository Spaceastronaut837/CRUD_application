package utils;

public class StringUtils {
	public static boolean isValid(String input)
	{
		if(input!=null && (input.trim().length()>0))
		{
			return true;
		}
		return false;
	}
	public static boolean isValid(int input)
	{
		if(input>0)
		{
			return true;
		}
		return false;
	}
}
