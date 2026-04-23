package models;

import java.util.HashMap;
import java.util.Map;

public class Catalogo {
    private static final Map<String, String> imagenes = new HashMap<>();

    static {
        // --- 30 MENÚS (PLATOS) ---
        imagenes.put("1", "https://images.unsplash.com/photo-1546069901-ba9599a7e63c");
        imagenes.put("2", "https://images.unsplash.com/photo-1567620985032-026c1250458c");
        imagenes.put("3", "https://images.unsplash.com/photo-1565299624946-b28f40a0ae38");
        imagenes.put("4", "https://images.unsplash.com/photo-1482049016688-2d3e1b311543");
        imagenes.put("5", "https://images.unsplash.com/photo-1467003909585-2f8a72700288");
        imagenes.put("6", "https://images.unsplash.com/photo-1540189549336-e6e99c3679fe");
        imagenes.put("7", "https://images.unsplash.com/photo-1512621776951-a57141f2eefd");
        imagenes.put("8", "https://images.unsplash.com/photo-1484723088339-fe28233e562e");
        imagenes.put("9", "https://images.unsplash.com/photo-1529006557810-274b9b2fc78c");
        imagenes.put("10", "https://images.unsplash.com/photo-1555939594-58d7cb561ad1");
        imagenes.put("11", "https://images.unsplash.com/photo-1504674900247-0877df9cc836");
        imagenes.put("12", "https://images.unsplash.com/photo-1476224203421-9ac39bcb3327");
        imagenes.put("13", "https://images.unsplash.com/photo-1432139555190-58524dae6a55");
        imagenes.put("14", "https://images.unsplash.com/photo-1473093226795-af9932fe5856");
        imagenes.put("15", "https://images.unsplash.com/photo-1511690656952-34342bb7c2f2");
        imagenes.put("16", "https://images.unsplash.com/photo-1493770348161-369560ae357d");
        imagenes.put("17", "https://images.unsplash.com/photo-1506084868730-342b1f45ff52");
        imagenes.put("18", "https://images.unsplash.com/photo-1547747656-ad9829b66808");
        imagenes.put("19", "https://images.unsplash.com/photo-1551183053-bf91a1d81141");
        imagenes.put("20", "https://images.unsplash.com/photo-1455619452474-d2be8b1e70cd");
        imagenes.put("21", "https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2");
        imagenes.put("22", "https://images.unsplash.com/photo-1490645935967-10de6ba17051");
        imagenes.put("23", "https://images.unsplash.com/photo-1504754524776-8f4f37790ca0");
        imagenes.put("24", "https://images.unsplash.com/photo-1533777857889-4be7c70b33f7");
        imagenes.put("25", "https://images.unsplash.com/photo-1476124369491-e7addf5db371");
        imagenes.put("26", "https://images.unsplash.com/photo-1558961363-fa8fdf82db35");
        imagenes.put("27", "https://images.unsplash.com/photo-1496116218417-1a781b1c416c");
        imagenes.put("28", "https://images.unsplash.com/photo-1543353071-873f17a7a088");
        imagenes.put("29", "https://images.unsplash.com/photo-1563379091339-03b17af4a4f9");
        imagenes.put("30", "https://images.unsplash.com/photo-1513104890138-7c749659a591");

        // --- 15 BEBIDAS ---
        imagenes.put("B1", "https://images.unsplash.com/photo-1544145945-f904253d0c71");
        imagenes.put("B2", "https://images.unsplash.com/photo-1513558161293-cdaf765ed2fd");
        imagenes.put("B3", "https://images.unsplash.com/photo-1536935338218-84424b61fa13");
        imagenes.put("B4", "https://images.unsplash.com/photo-1543157145-f77cda387e65");
        imagenes.put("B5", "https://images.unsplash.com/photo-1497515114629-f71d768fd07c");
        imagenes.put("B6", "https://images.unsplash.com/photo-1556679343-c7306c1976bc");
        imagenes.put("B7", "https://images.unsplash.com/photo-1622483767028-3f66f32aef97");
        imagenes.put("B8", "https://images.unsplash.com/photo-1559839914-17aae19cea9e");
        imagenes.put("B9", "https://images.unsplash.com/photo-1523362622747-adbf93f21304");
        imagenes.put("B10", "https://images.unsplash.com/photo-1595981267035-7b04ca84a82d");
        imagenes.put("B11", "https://images.unsplash.com/photo-1551024709-8f23befc6f87");
        imagenes.put("B12", "https://images.unsplash.com/photo-1514362545857-3bc16c4c7d1b");
        imagenes.put("B13", "https://images.unsplash.com/photo-1553530666-ba11a7da3888");
        imagenes.put("B14", "https://images.unsplash.com/photo-1499638472904-ea5c6178a300");
        imagenes.put("B15", "https://images.unsplash.com/photo-1510812431401-41d2bd2722f3");
        
     // --- 12 POSTRES ---
        imagenes.put("P1", "https://images.unsplash.com/photo-1576618148400-f54bed99fcfd");
        imagenes.put("P2", "https://images.unsplash.com/photo-1551024601-bec78aea704b");
        imagenes.put("P3", "https://images.unsplash.com/photo-1536633100342-996c9c824f9a");
        imagenes.put("P4", "https://images.unsplash.com/photo-1541783245831-57d6fb0926d3");
        imagenes.put("P5", "https://images.unsplash.com/photo-1505394033223-264f14ad70c6");
        imagenes.put("P6", "https://images.unsplash.com/photo-1488477181946-6428a0291777");
        imagenes.put("P7", "https://images.unsplash.com/photo-1578985545062-69928b1d9587");
        imagenes.put("P8", "https://images.unsplash.com/photo-1519915028121-7d3463d20b13");
        imagenes.put("P9", "https://images.unsplash.com/photo-1603532612706-58696d51f45b");
        imagenes.put("P10", "https://images.unsplash.com/photo-1563805042-7684c019e1cb");
        imagenes.put("P11", "https://images.unsplash.com/photo-1501443762994-82bd5dace89a");
        imagenes.put("P12", "https://images.unsplash.com/photo-1533134242443-d4fd215305ad");
    }

    public static String getUrl(String id) {
        return imagenes.getOrDefault(id, "https://via.placeholder.com/300");
    }
}