function Q=Acc(index,assigned)   
total = 0;

for i=1:1500
    if index(i)==assigned(i);
        total = total+1;
    end
end

Q=total/1500;
