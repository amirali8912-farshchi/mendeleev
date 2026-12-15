const sending_elements = JSON.parse(document.getElementById('sending_elements').value.replace('<script id="sending_elements" type="application/json">', "").replace("</script>", ""));
const colorsclass = { 'S': 'Red', 'P': 'Blue', 'D': 'Green', 'F': 'Yellow' };
function importingmendeleev() {

    for (let index = 1; index <= Object.keys(sending_elements).length; index++) {
        const information = sending_elements[index];
        console.log(information);

        const element = document.getElementById(`${index}`);
        element.innerHTML = `
                            <div class="top">
                                <span class="number">${index}</span>
                            </div>
                            <div class="symbol">${information['Symbol']}</div>
                            <div class="name">${information['Name']}</div>
                            <span>${information['Mass']}</span>
                        `
        element.className = `element ${colorsclass[information['Category']]}`
        element.setAttribute("onclick", `gettinginformationofelement("${information['Symbol']}","${index}")`)
    };
};
importingmendeleev();
async function gettinginformationofelement(elementsymbol, id) {
    let position = document.getElementById(id).getBoundingClientRect();
    let widget = document.getElementById('widget');

    widget.className = 'widget showable';

    widget.style.position = "absolute";
    widget.style.top = `${position.top + window.scrollY}px`;
    widget.style.left = `${position.left + window.scrollX}px`;
    let response = await fetch("/elementinformation/", {
        method: "POST",
        headers: {
            "Content-Type": "application/json"
        },
        body: JSON.stringify({ element: elementsymbol })
    });
    response = await response.json();
    console.log(response);

    // const response = { 'isotops': [{ "massnumber": 1, "name": "اورانیوم238", "stable": "True" }, { "massnumber": 2, "name": "اورانیوم238", "stable": "False" }, { "massnumber": 3, "name": "اورانیوم238", "stable": "True" }], "loees": 8, 'Sherodinger': [{ "layer": 1, "minilayer": "S", "electron": 2 }, { "layer": 2, "minilayer": "S", "electron": 2 }, { "layer": 2, "minilayer": "p", "electron": 6 }, { "layer": 3, "minilayer": "S", "electron": 1 }], "group": 1, "line": 3, "Atomic_number": 10, "Mass": 1.23, "Name": "Hydrogen" };
    const outputs = {
        "Atomic_number": 0, "Symbol": () => { document.querySelectorAll(`#Symbol`).forEach(element => { element.innerHTML = `${elementsymbol}` }) }, 'loees': () => { if (response["loees"] <= 8) { for (let index = 1; index <= response["loees"]; index++) { document.getElementById(`CE${index}`).setAttribute("style", "display:block;") }; document.getElementById("loees").className=document.getElementById("loees").className.replace("undefined","") } else if (response["loees"]="False"){ document.getElementById("loees").className+=" undefined "}else{alert("بیا 👍👍👍👍👍👍👍👍")}}
        , "Mass": 0, "Name": 0, "Sherodinger": () => { document.querySelectorAll("#Sherodinger").forEach(element => { element.innerHTML = ""; response["Sherodinger"].forEach(layer => { element.innerHTML += `<div class="elementrow"><h2>${layer["layer"]}</h2><h2>${layer["minilayer"]}</h2><h3>${layer["electron"]}</h3></div>` }) }) }, "isotops": () => { document.querySelectorAll("#isotops").forEach(element => { element.innerHTML = ""; response["isotops"].forEach(isotop => { element.innerHTML += `<div class="column widgetchild"><div class="elementrow"><h3>${isotop["mass"]}</h3><h1>${elementsymbol}</h1></div><h2>${isotop["name_fa"]}</h2><p>${isotop["stability"] == "stable" ? "پایدار" : "ناپایدار"}</p></div>` }) }) }
    }
    Object.keys(outputs).forEach(output => {
        if (outputs[output] == 0) {
            document.querySelectorAll(`#${output}`).forEach(element => { element.innerHTML = `${response[output]}` })
        } else {
            outputs[output]()
        }
    });
}
document.getElementById("closeButtom").addEventListener("click", () => {
    document.getElementById('widget').setAttribute("class", "widget hidden");
})