function random_int = rand_pm()
    % Generate a random integer between 1 and 2
    random_int = randi([1, 2]);

    % Map the random integer to -1 or 1
    if random_int == 1
        random_int = -1;
    else
        random_int = 1;
    end
end

