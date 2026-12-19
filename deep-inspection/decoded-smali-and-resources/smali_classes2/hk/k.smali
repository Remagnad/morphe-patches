.class public final Lhk/k;
.super Ljava/util/HashMap;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 154
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const v0, -0xccceba

    .line 155
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "zk"

    invoke-virtual {p0, v1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, -0x7a868a

    .line 156
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "ck"

    invoke-virtual {p0, v1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, -0x3b4c53

    .line 157
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "cw"

    invoke-virtual {p0, v1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, -0x484c51

    .line 158
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "zw"

    invoke-virtual {p0, v1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, -0x615555

    .line 159
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "zg"

    invoke-virtual {p0, v1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, -0x485fa4

    .line 160
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "zy"

    invoke-virtual {p0, v1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, -0x8a6240

    .line 161
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "zb"

    invoke-virtual {p0, v1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, -0x446663

    .line 162
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "zi"

    invoke-virtual {p0, v2, v1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "zs"

    .line 163
    invoke-virtual {p0, v1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, -0x1cd2d3

    .line 164
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "zr"

    invoke-virtual {p0, v1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, -0x171718

    .line 165
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "silver"

    invoke-virtual {p0, v1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, -0x347dab

    .line 166
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "cooper"

    invoke-virtual {p0, v1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, 0x902c3f

    .line 167
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "burgundyred"

    invoke-virtual {p0, v1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 1
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 2
    new-instance p1, Landroid/util/Pair;

    const-string v0, "\uc740"

    const-string v1, "\ub294"

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v2, "\uc740(\ub294)"

    invoke-virtual {p0, v2, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "(\uc740)\ub294"

    invoke-virtual {p0, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    new-instance p1, Landroid/util/Pair;

    const-string v0, "\uc774"

    const-string v1, "\uac00"

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v2, "\uc774(\uac00)"

    invoke-virtual {p0, v2, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "(\uc774)\uac00"

    invoke-virtual {p0, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    new-instance p1, Landroid/util/Pair;

    const-string v0, "\uc744"

    const-string v1, "\ub97c"

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v2, "\uc744(\ub97c)"

    invoke-virtual {p0, v2, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "(\uc744)\ub97c"

    invoke-virtual {p0, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    new-instance p1, Landroid/util/Pair;

    const-string v0, "\uacfc"

    const-string v1, "\uc640"

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v2, "\uc640(\uacfc)"

    invoke-virtual {p0, v2, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "(\uc640)\uacfc"

    invoke-virtual {p0, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    new-instance p1, Landroid/util/Pair;

    const-string v0, "\uc544"

    const-string v1, "\uc57c"

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v2, "\uc544(\uc57c)"

    invoke-virtual {p0, v2, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "(\uc544)\uc57c"

    invoke-virtual {p0, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    new-instance p1, Landroid/util/Pair;

    const-string v0, "\uc774\uc5ec"

    const-string v1, "\uc5ec"

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "(\uc774)\uc5ec"

    invoke-virtual {p0, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    new-instance p1, Landroid/util/Pair;

    const-string v0, "\uc73c\ub85c"

    const-string v1, "\ub85c"

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "(\uc73c)\ub85c"

    invoke-virtual {p0, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    new-instance p1, Landroid/util/Pair;

    const-string v0, "\uc774\ub77c"

    const-string v1, "\ub77c"

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "(\uc774)\ub77c"

    invoke-virtual {p0, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    new-instance p1, Landroid/util/Pair;

    const-string v0, "\uc774\uc5d0"

    const-string v1, "\uc608"

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v2, "(\uc774\uc5d0)\uc608"

    invoke-virtual {p0, v2, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "\uc774\uc5d0(\uc608)"

    invoke-virtual {p0, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    new-instance p1, Landroid/util/Pair;

    const-string v0, "\uc774\uc5c8"

    const-string v1, "\uc600"

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v2, "(\uc774\uc5c8)\uc600"

    invoke-virtual {p0, v2, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "\uc774\uc5c8(\uc600)"

    invoke-virtual {p0, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    new-instance p1, Landroid/util/Pair;

    const-string v0, "\uc774\ub124"

    const-string v1, "\ub124"

    invoke-direct {p1, v0, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v0, "(\uc774)\ub124"

    invoke-virtual {p0, v0, p1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 20
    :cond_0
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    const/16 p1, 0x30

    .line 21
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    new-instance v0, Landroid/util/Pair;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 p1, 0x31

    .line 22
    invoke-static {p1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x32

    .line 23
    invoke-static {v1, v1, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x33

    .line 24
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x34

    .line 25
    invoke-static {v1, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x35

    .line 26
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x36

    .line 27
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x37

    .line 28
    invoke-static {v1, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x38

    .line 29
    invoke-static {v1, v1, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x39

    .line 30
    invoke-static {v1, v1, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x25

    .line 31
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const v0, 0xff05

    .line 32
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x24

    .line 33
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x23

    .line 34
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x2103

    .line 35
    invoke-static {v1, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x2109

    .line 36
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x33a5

    .line 37
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x2b

    .line 38
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0xb0

    .line 39
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0xba

    .line 40
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x33c4

    .line 41
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x3396

    .line 42
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x2113

    .line 43
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x33c8

    .line 44
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x3385

    .line 45
    invoke-static {v1, v1, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x3386

    .line 46
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x3387

    .line 47
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    const/16 v0, 0x33d4

    .line 48
    invoke-static {v2, v2, p0, p1, v0}, Lcom/honeyspace/ui/common/parser/a;->f(Ljava/lang/Boolean;Ljava/lang/Boolean;Lhk/k;Ljava/lang/Character;C)Ljava/lang/Character;

    move-result-object p1

    .line 49
    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, v2, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0, p1, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
