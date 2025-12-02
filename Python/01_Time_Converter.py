def convert_minutes_to_human_readable(total_minutes):
    """
    Converts a given number of minutes into 'X hrs Y minutes' format.
    """
    if total_minutes < 0:
        return "Invalid input: Minutes cannot be negative"
        
    hours = total_minutes // 60  
    minutes = total_minutes % 60 
    
    
    hr_label = "hr" if hours == 1 else "hrs"
    return f"{hours} {hr_label} {minutes} minutes"

# --- Test Cases ---
if __name__ == "__main__":
    # Test 1
    mins1 = 130
    print(f"Input: {mins1} -> Output: {convert_minutes_to_human_readable(mins1)}")
    
    # Test 2
    mins2 = 110
    print(f"Input: {mins2} -> Output: {convert_minutes_to_human_readable(mins2)}")