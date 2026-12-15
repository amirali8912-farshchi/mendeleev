afba = {
    'S': 0,
    'P': 1,
    'D': 2,
    'F': 3
}

capacity = {
    'S': 2,
    'P': 6,
    'D': 10,
    'F': 14
}


def generate_orbitals(max_layer):
    orbitals = []

    for n in range(1, max_layer + 1):
        for orbital, l in afba.items():
            if l < n:
                orbitals.append((n, orbital, n + l))

    return sorted(orbitals, key=lambda x: (x[2], x[0]))


class Mini_Layers:
    def __init__(self,layer,minilayer,electron):
        self.layer=layer
        self.minilayer=minilayer
        self.electron=electron
    def nl(self):
        # print(self.layer,self.minilayer,self.electron)
        return self.layer+afba[self.minilayer]
#10 => 1s2 2s2 2p6
class element:
    def __init__(self,element):
        self.result = []
        self.element=element
    def MakeUp(self):

        for n, orbital, nl in generate_orbitals(7):
            electrons = min(capacity[orbital], self.element)

            if electrons > 0:
                self.element -= electrons
                self.result.append(Mini_Layers(n, orbital, electrons))

            if self.element == 0:
                break

        return self.result
    def last_minilayer(self):
        return self.result[-1]
    def loees(self):
        if self.MakeUp()[-1].minilayer=="S" or self.MakeUp()[-1].minilayer=="P":
            loees=0
            for i in self.result:
                if i.layer ==self.MakeUp()[-1].layer:
                    loees+=i.electron
            return loees
        else:
            return "False"
    def location(self):
        self.MakeUp()
        line=self.result[-1].layer
        ways={'S':lambda : self.result[-1].electron,"P":lambda : self.result[-1].electron+12,'D':lambda : self.result[-1].electron+2,'f':lambda : 3}
        Group= ways[self.result[-1].minilayer]()
        return line,Group
