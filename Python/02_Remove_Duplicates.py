def remove_duplicates_loop(input_string):
    """
    Removes duplicate characters from a string using a loop 
    and prints the unique string.
    """
    unique_string = ""
    
    
    for char in input_string:
        if char not in unique_string:
            unique_string += char
            
    print(unique_string)

# --- Test Cases ---
if __name__ == "__main__":
    test_str = "programming"
    print(f"Original: {test_str}")
    print("Unique: ", end="")
    remove_duplicates_loop(test_str)
    
    print("\n")
    
    test_str_2 = "hello world"
    print(f"Original: {test_str_2}")
    print("Unique: ", end="")
    remove_duplicates_loop(test_str_2)