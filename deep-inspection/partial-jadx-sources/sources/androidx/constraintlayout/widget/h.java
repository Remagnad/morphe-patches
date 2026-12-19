package androidx.constraintlayout.widget;

import android.content.Context;
import android.content.res.XmlResourceParser;
import android.util.Log;
import android.util.SparseArray;
import android.util.Xml;
import java.io.IOException;
import java.util.Locale;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ConstraintLayout f1538a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1539b = -1;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f1540c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SparseArray f1541d = new SparseArray();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final SparseArray f1542e = new SparseArray();

    /* JADX WARN: Code duplicated, block: B:28:0x006e  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public h(Context context, ConstraintLayout constraintLayout, int i6) {
        this.f1538a = constraintLayout;
        XmlResourceParser xml = context.getResources().getXml(i6);
        try {
            int eventType = xml.getEventType();
            f fVar = null;
            while (true) {
                byte b3 = 1;
                if (eventType == 1) {
                    return;
                }
                if (eventType == 0) {
                    xml.getName();
                } else if (eventType == 2) {
                    String name = xml.getName();
                    switch (name.hashCode()) {
                        case -1349929691:
                            if (!name.equals("ConstraintSet")) {
                                b3 = -1;
                            } else {
                                b3 = 4;
                            }
                            break;
                        case 80204913:
                            if (!name.equals("State")) {
                                b3 = -1;
                            } else {
                                b3 = 2;
                            }
                            break;
                        case 1382829617:
                            if (!name.equals("StateSet")) {
                                b3 = -1;
                            }
                            break;
                        case 1657696882:
                            if (!name.equals("layoutDescription")) {
                                b3 = -1;
                            } else {
                                b3 = 0;
                            }
                            break;
                        case 1901439077:
                            if (!name.equals("Variant")) {
                                b3 = -1;
                            } else {
                                b3 = 3;
                            }
                            break;
                        default:
                            b3 = -1;
                            break;
                    }
                    if (b3 == 2) {
                        f fVar2 = new f(context, xml);
                        this.f1541d.put(fVar2.f1528a, fVar2);
                        fVar = fVar2;
                    } else if (b3 == 3) {
                        g gVar = new g(context, xml);
                        if (fVar != null) {
                            fVar.f1529b.add(gVar);
                        }
                    } else if (b3 == 4) {
                        a(context, xml);
                    }
                }
                eventType = xml.next();
            }
        } catch (IOException e3) {
            e3.printStackTrace();
        } catch (XmlPullParserException e10) {
            e10.printStackTrace();
        }
    }

    /* JADX WARN: Code duplicated, block: B:41:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:81:0x0136  */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    public final void a(Context context, XmlResourceParser xmlResourceParser) {
        j jVarF;
        byte b3;
        o oVar = new o();
        int attributeCount = xmlResourceParser.getAttributeCount();
        for (int i6 = 0; i6 < attributeCount; i6++) {
            String attributeName = xmlResourceParser.getAttributeName(i6);
            String attributeValue = xmlResourceParser.getAttributeValue(i6);
            if (attributeName != null && attributeValue != null && "id".equals(attributeName)) {
                int identifier = attributeValue.contains("/") ? context.getResources().getIdentifier(attributeValue.substring(attributeValue.indexOf(47) + 1), "id", context.getPackageName()) : -1;
                if (identifier == -1) {
                    if (attributeValue.length() > 1) {
                        identifier = Integer.parseInt(attributeValue.substring(1));
                    } else {
                        Log.e("ConstraintLayoutStates", "error in parsing id");
                    }
                }
                try {
                    int eventType = xmlResourceParser.getEventType();
                    j jVar = null;
                    while (eventType != 1) {
                        if (eventType == 0) {
                            xmlResourceParser.getName();
                        } else if (eventType == 2) {
                            switch (xmlResourceParser.getName()) {
                                case "Constraint":
                                    jVarF = o.f(context, Xml.asAttributeSet(xmlResourceParser), false);
                                    break;
                                case "ConstraintOverride":
                                    jVarF = o.f(context, Xml.asAttributeSet(xmlResourceParser), true);
                                    break;
                                case "Guideline":
                                    jVarF = o.f(context, Xml.asAttributeSet(xmlResourceParser), false);
                                    jVarF.f1558d.f1562a = true;
                                    break;
                                case "Barrier":
                                    jVarF = o.f(context, Xml.asAttributeSet(xmlResourceParser), false);
                                    jVarF.f1558d.f1576h0 = 1;
                                    break;
                                case "PropertySet":
                                    if (jVar == null) {
                                        throw new RuntimeException("XML parser error must be within a Constraint " + xmlResourceParser.getLineNumber());
                                    }
                                    jVar.f1556b.a(context, Xml.asAttributeSet(xmlResourceParser));
                                    continue;
                                    break;
                                    break;
                                case "Transform":
                                    if (jVar == null) {
                                        throw new RuntimeException("XML parser error must be within a Constraint " + xmlResourceParser.getLineNumber());
                                    }
                                    jVar.f1559e.a(context, Xml.asAttributeSet(xmlResourceParser));
                                    continue;
                                    break;
                                    break;
                                case "Layout":
                                    if (jVar == null) {
                                        throw new RuntimeException("XML parser error must be within a Constraint " + xmlResourceParser.getLineNumber());
                                    }
                                    jVar.f1558d.a(context, Xml.asAttributeSet(xmlResourceParser));
                                    continue;
                                    break;
                                    break;
                                case "Motion":
                                    if (jVar == null) {
                                        throw new RuntimeException("XML parser error must be within a Constraint " + xmlResourceParser.getLineNumber());
                                    }
                                    jVar.f1557c.a(context, Xml.asAttributeSet(xmlResourceParser));
                                    continue;
                                    break;
                                    break;
                                case "CustomAttribute":
                                case "CustomMethod":
                                    if (jVar == null) {
                                        throw new RuntimeException("XML parser error must be within a Constraint " + xmlResourceParser.getLineNumber());
                                    }
                                    a.a(context, xmlResourceParser, jVar.f1560f);
                                    continue;
                                    break;
                                    break;
                                default:
                                    continue;
                                    break;
                            }
                            jVar = jVarF;
                        } else if (eventType == 3) {
                            String lowerCase = xmlResourceParser.getName().toLowerCase(Locale.ROOT);
                            switch (lowerCase.hashCode()) {
                                case -2075718416:
                                    if (lowerCase.equals("guideline")) {
                                        b3 = 3;
                                    } else {
                                        b3 = -1;
                                    }
                                    break;
                                case -190376483:
                                    if (lowerCase.equals("constraint")) {
                                        b3 = 1;
                                    } else {
                                        b3 = -1;
                                    }
                                    break;
                                case 426575017:
                                    if (lowerCase.equals("constraintoverride")) {
                                        b3 = 2;
                                    } else {
                                        b3 = -1;
                                    }
                                    break;
                                case 2146106725:
                                    if (lowerCase.equals("constraintset")) {
                                        b3 = 0;
                                    } else {
                                        b3 = -1;
                                    }
                                    break;
                                default:
                                    b3 = -1;
                                    break;
                            }
                            if (b3 == 0) {
                                this.f1542e.put(identifier, oVar);
                                return;
                            } else if (b3 == 1 || b3 == 2 || b3 == 3) {
                                oVar.f1634c.put(Integer.valueOf(jVar.f1555a), jVar);
                                jVar = null;
                            }
                        }
                        eventType = xmlResourceParser.next();
                    }
                } catch (IOException e3) {
                    e3.printStackTrace();
                } catch (XmlPullParserException e10) {
                    e10.printStackTrace();
                }
                this.f1542e.put(identifier, oVar);
                return;
            }
        }
    }
}
