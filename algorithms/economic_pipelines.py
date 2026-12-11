def economic_pipeline(p):
    cost = 0
    while len(p) > 1:
        p.sort()

        first  = p.pop(0) 
        second = p.pop(0)

        new_element = first + second
        cost = cost + (new_element)

        p.append(new_element)
        ##p.insert(0, new_element)
    return cost


if __name__ == "__main__":
    p = [4,3,2,6]
    answer = economic_pipeline(p)

    assert answer == 29
