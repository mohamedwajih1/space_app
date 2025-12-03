import 'package:space_app/core/managers/images_manager/images_2d_manager.dart';
import '../images_manager/images_3d_manager.dart';

class Planet {
   String name;
   String image2D;
   String image3D;
   String title;
   String about;
   String scientificInformation;

  Planet({
    required this.name,
    required this.image2D,
    required this.image3D,
    required this.title,
    required this.about,
    required this.scientificInformation,


  });
   static List<Planet> planets = [
     Planet(
       name: 'Sun',
       image2D: Images2dManager.sun,
       image3D: Images3dManager.sun,
       title: "Our Solar System's Star",
       about: 'The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Suns magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.',
       scientificInformation:
       "Distance from Sun (km): 0\n"
           "Length of Day (hours): 0\n"
           "Orbital Period (Earth years): 0\n"
           "Radius (km): 695700\n"
           "Mass (kg): 1.989 × 10³⁰\n"
           "Gravity (m/s²): 274\n"
           "Surface Area (km²): 6.09 × 10¹²"
     ),
     Planet(
       name: 'Mercury',
       image2D: Images2dManager.mercury,
       image3D: Images3dManager.mercury,
       title: 'The Closest Planet',
       about: 'The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Suns magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.',
         scientificInformation:
         "Distance from Sun (km): 57909227\n"
             "Length of Day (hours): 1407.6\n"
             "Orbital Period (Earth years): 0.24\n"
             "Radius (km): 2439.7\n"
             "Mass (kg): 3.301 × 10²³\n"
             "Gravity (m/s²): 3.7\n"
             "Surface Area (km²): 7.48 × 10⁷"
             ),
     Planet(
       name: 'Venus',
       image2D: Images2dManager.venus,
       image3D: Images3dManager.venus,
       title: 'The Hottest Planet',
       about: 'Venus is often referred to as Earths twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system. This greenhouse effect has created a hostile environment with temperatures hot enough to melt lead. Venus is also shrouded in a thick layer of sulfuric acid clouds, which reflect sunlight and give it a yellowish appearance.',
         scientificInformation:
         "Distance from Sun (km): 108209072\n"
             "Length of Day (hours): 5832.2\n"
             "Orbital Period (Earth years): 0.62\n"
             "Radius (km): 6051.8\n"
             "Mass (kg): 4.867 × 10²⁴\n"
             "Gravity (m/s²): 8.87\n"
             "Surface Area (km²): 4.60 × 10⁸"
     ),
     Planet(
       name: 'Earth',
       image2D: Images2dManager.earth,
       image3D: Images3dManager.earth,
       title: 'Our Home Planet',
       about: 'Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earths magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.',
         scientificInformation:
         "Distance from Sun (km): 149598026\n"
             "Length of Day (hours): 23.93\n"
             "Orbital Period (Earth years): 1\n"
             "Radius (km): 6371\n"
             "Mass (kg): 5.972 × 10²⁴\n"
             "Gravity (m/s²): 9.81\n"
             "Surface Area (km²): 5.10 × 10⁸"
     ),
     Planet(
       name: 'Mars',
       image2D: Images2dManager.mars,
       image3D: Images3dManager.mars,
       title: 'The Red Planet',
       about: 'Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere. It has polar ice caps, ancient riverbeds, and evidence of past volcanic activity, suggesting that it once had a warmer, wetter climate. Mars is a prime target for exploration due to its potential for past or present life, and NASAs Perseverance rover is currently searching for signs of ancient microbial life on the planets surface.',
         scientificInformation:
         "Distance from Sun (km): 227943824\n"
             "Length of Day (hours): 24.62\n"
             "Orbital Period (Earth years): 1.88\n"
             "Radius (km): 3389.5\n"
             "Mass (kg): 6.39 × 10²³\n"
             "Gravity (m/s²): 3.71\n"
             "Surface Area (km²): 1.45 × 10⁸"
     ),
     Planet(
       name: 'Jupiter',
       image2D: Images2dManager.jupiter,
       image3D: Images3dManager.jupiter,
       title: 'The Giant Planet',
       about: 'Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life.',
         scientificInformation:
         "Distance from Sun (km): 778547669\n"
             "Length of Day (hours): 9.92\n"
             "Orbital Period (Earth years): 11.86\n"
             "Radius (km): 69911\n"
             "Mass (kg): 1.898 × 10²⁷\n"
             "Gravity (m/s²): 24.79\n"
             "Surface Area (km²): 6.21 × 10¹⁵"
     ),
     Planet(
       name: 'Saturn',
       image2D: Images2dManager.saturn,
       image3D: Images3dManager.saturn,
       title: 'The Ringed Planet',
       about: 'Saturn is best known for its spectacular rings, which are composed of countless ice particles and rocks. It is a gas giant with a composition similar to Jupiter, but its rings and moons give it a distinct appearance. Saturns largest moon, Titan, has a thick atmosphere and is the only known celestial body outside of Earth with liquid lakes and rivers.',
         scientificInformation:
         "Distance from Sun (km): 1426666422\n"
             "Length of Day (hours): 10.66\n"
             "Orbital Period (Earth years): 29.46\n"
             "Radius (km): 58232\n"
             "Mass (kg): 5.683 × 10²⁶\n"
             "Gravity (m/s²): 10.44\n"
             "Surface Area (km²): 4.27 × 10¹⁵"
     ),
     Planet(
       name: 'Uranus',
       image2D: Images2dManager.uranus,
       image3D: Images3dManager.uranus,
       title: 'The Ice Giant',
       about: 'Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. It is surrounded by faint rings and has numerous moons, including Miranda, known for its chaotic terrain. Uranuss atmosphere is composed primarily of hydrogen, helium, and methane, giving it a pale blue color.',
         scientificInformation:
         "Distance from Sun (km): 2870990000\n"
             "Length of Day (hours): 17.24\n"
             "Orbital Period (Earth years): 84.01\n"
             "Radius (km): 25362\n"
             "Mass (kg): 8.681 × 10²⁵\n"
             "Gravity (m/s²): 8.69\n"
             "Surface Area (km²): 8.1 × 10¹⁵"
     ),
     Planet(
       name: 'Neptune',
       image2D: Images2dManager.neptune,
       image3D: Images3dManager.neptune,
       title: 'The Windy Planet',
       about: 'Neptune is the farthest planet from the Sun and is another ice giant. Its atmosphere is similar to Uranus, but it is a deeper blue color due to the presence of methane. Neptune has several moons, including Triton, which orbits the planet in a retrograde direction and is believed to be a captured Kuiper Belt object.',
         scientificInformation:
         "Distance from Sun (km): 4498252900\n"
             "Length of Day (hours): 16.11\n"
             "Orbital Period (Earth years): 164.8\n"
             "Radius (km): 24622\n"
             "Mass (kg): 1.024 × 10²⁶\n"
             "Gravity (m/s²): 11.15\n"
             "Surface Area (km²): 7.65 × 10¹⁵"
     ),
   ];

}


