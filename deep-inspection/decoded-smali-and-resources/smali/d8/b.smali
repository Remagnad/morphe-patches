.class public final Ld8/b;
.super Ld8/c;
.source "SourceFile"


# static fields
.field public static final k:Lmm/j;


# instance fields
.field public final j:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lq/a;->D:Lq/a;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    sput-object v0, Ld8/b;->k:Lmm/j;

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 8

    invoke-direct {p0}, Ld8/c;-><init>()V

    iput-boolean p1, p0, Ld8/b;->j:Z

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Self validation. Result: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object p1, Ld8/c;->a:[C

    const/4 v0, 0x0

    aget-char v1, p1, v0

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    move v3, v0

    :goto_0
    const/16 v4, 0x197

    const-string v5, "log"

    const-string v6, "HanziToPinyin"

    if-ge v3, v4, :cond_2

    aget-char v4, p1, v3

    if-ne v1, v4, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    sget-object v7, Ld8/c;->i:Ljava/text/Collator;

    invoke-virtual {v7, v2, v4}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Internal error in Unihan table. The last string "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  is greater than current string "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2e

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_1
    move-object v2, v4

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    :goto_2
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static a(Ljava/lang/StringBuilder;Ljava/util/ArrayList;I)V
    .locals 2

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sb.toString()"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ld8/f;

    invoke-direct {v1, v0, p2, v0}, Ld8/f;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->setLength(I)V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 19

    move-object/from16 v0, p1

    const-string v1, "input"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v2, p0

    iget-boolean v2, v2, Ld8/b;->j:Z

    if-eqz v2, :cond_2f

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    if-eqz v2, :cond_1

    goto/16 :goto_1d

    :cond_1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move v6, v3

    move v7, v4

    :goto_1
    if-ge v6, v2, :cond_2d

    invoke-virtual {v0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x20

    if-ne v8, v9, :cond_4

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_2

    move v8, v4

    goto :goto_2

    :cond_2
    move v8, v3

    :goto_2
    if-eqz v8, :cond_3

    invoke-static {v5, v1, v7}, Ld8/b;->a(Ljava/lang/StringBuilder;Ljava/util/ArrayList;I)V

    :cond_3
    move v3, v4

    goto/16 :goto_1b

    :cond_4
    const/16 v9, 0x100

    if-ge v8, v9, :cond_7

    if-eq v7, v4, :cond_6

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_5

    move v9, v4

    goto :goto_3

    :cond_5
    move v9, v3

    :goto_3
    if-eqz v9, :cond_6

    invoke-static {v5, v1, v7}, Ld8/b;->a(Ljava/lang/StringBuilder;Ljava/util/ArrayList;I)V

    :cond_6
    invoke-static {v8}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v3, v4

    move v7, v3

    goto/16 :goto_1b

    :cond_7
    const/16 v10, 0x3400

    invoke-static {v8, v10}, Lgi/k;->o(II)I

    move-result v11

    const/4 v12, 0x3

    if-gez v11, :cond_a

    if-eq v7, v12, :cond_9

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v9

    if-lez v9, :cond_8

    move v9, v4

    goto :goto_4

    :cond_8
    move v9, v3

    :goto_4
    if-eqz v9, :cond_9

    invoke-static {v5, v1, v7}, Ld8/b;->a(Ljava/lang/StringBuilder;Ljava/util/ArrayList;I)V

    :cond_9
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v3, v4

    move v7, v12

    goto/16 :goto_1b

    :cond_a
    new-instance v11, Ld8/f;

    const-string v13, ""

    invoke-direct {v11, v13, v3, v13}, Ld8/f;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v13

    move v14, v3

    :goto_5
    const/16 v15, 0x1b

    const/4 v3, -0x1

    if-ge v14, v15, :cond_c

    sget-object v15, Ld8/c;->g:[C

    aget-char v15, v15, v14

    invoke-static {v15}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v15}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_b

    sget-object v15, Ld8/c;->h:[I

    aget v14, v15, v14

    goto :goto_6

    :cond_b
    add-int/lit8 v14, v14, 0x1

    const/4 v3, 0x0

    goto :goto_5

    :cond_c
    move v14, v3

    :goto_6
    const/4 v15, 0x2

    if-le v14, v3, :cond_d

    iput v15, v11, Ld8/f;->a:I

    move v3, v4

    goto/16 :goto_16

    :cond_d
    const-string v3, "<set-?>"

    if-ge v8, v9, :cond_e

    iput v4, v11, Ld8/f;->a:I

    invoke-static {v13, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v13, v11, Ld8/f;->c:Ljava/lang/String;

    goto :goto_7

    :cond_e
    invoke-static {v8, v10}, Lgi/k;->o(II)I

    move-result v9

    if-gez v9, :cond_f

    iput v12, v11, Ld8/f;->a:I

    invoke-static {v13, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v13, v11, Ld8/f;->c:Ljava/lang/String;

    goto :goto_7

    :cond_f
    const-string v9, "\u963f"

    sget-object v10, Ld8/c;->i:Ljava/text/Collator;

    invoke-virtual {v10, v13, v9}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    if-gez v9, :cond_10

    iput v12, v11, Ld8/f;->a:I

    invoke-static {v13, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v13, v11, Ld8/f;->c:Ljava/lang/String;

    goto :goto_7

    :cond_10
    const/16 v16, 0x196

    if-nez v9, :cond_11

    iput v15, v11, Ld8/f;->a:I

    const/4 v14, 0x0

    goto :goto_8

    :cond_11
    const-string v9, "\u84d9"

    invoke-virtual {v10, v13, v9}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_12

    iput v12, v11, Ld8/f;->a:I

    invoke-static {v13, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v13, v11, Ld8/f;->c:Ljava/lang/String;

    :goto_7
    move v3, v4

    goto/16 :goto_18

    :cond_12
    if-nez v9, :cond_13

    iput v15, v11, Ld8/f;->a:I

    move/from16 v14, v16

    :cond_13
    :goto_8
    iput v15, v11, Ld8/f;->a:I

    if-gez v14, :cond_24

    invoke-static {v8}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    sget-object v17, Ld8/c;->c:[C

    const/4 v12, 0x0

    :goto_9
    const/16 v15, 0x39

    if-ge v12, v15, :cond_15

    aget-char v15, v17, v12

    invoke-static {v15}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v15

    invoke-static {v3, v15}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_14

    move v12, v4

    goto :goto_a

    :cond_14
    add-int/lit8 v12, v12, 0x1

    goto :goto_9

    :cond_15
    const/4 v12, 0x0

    :goto_a
    if-nez v12, :cond_17

    sget-object v15, Ld8/c;->d:[C

    const/4 v4, 0x0

    :goto_b
    const/16 v0, 0xd

    if-ge v4, v0, :cond_17

    aget-char v0, v15, v4

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x2

    const/4 v12, 0x1

    goto :goto_c

    :cond_16
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    :cond_17
    move v0, v12

    :goto_c
    if-nez v12, :cond_19

    sget-object v4, Ld8/c;->e:[C

    move/from16 v18, v0

    const/4 v15, 0x0

    :goto_d
    const/16 v0, 0xb

    if-ge v15, v0, :cond_1a

    aget-char v0, v4, v15

    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x3

    const/4 v12, 0x1

    goto :goto_e

    :cond_18
    add-int/lit8 v15, v15, 0x1

    goto :goto_d

    :cond_19
    move/from16 v18, v0

    :cond_1a
    move/from16 v0, v18

    :goto_e
    if-nez v12, :cond_1c

    sget-object v12, Ld8/c;->f:[C

    const/4 v15, 0x0

    :goto_f
    const/4 v4, 0x5

    if-ge v15, v4, :cond_1c

    aget-char v4, v12, v15

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    const/4 v0, 0x4

    goto :goto_10

    :cond_1b
    add-int/lit8 v15, v15, 0x1

    goto :goto_f

    :cond_1c
    :goto_10
    const/4 v3, 0x1

    if-eq v0, v3, :cond_20

    const/4 v4, 0x2

    if-eq v0, v4, :cond_1f

    const/4 v12, 0x3

    if-eq v0, v12, :cond_1e

    const/4 v12, 0x4

    if-eq v0, v12, :cond_1d

    const/4 v0, 0x0

    goto :goto_12

    :cond_1d
    iput v4, v11, Ld8/f;->a:I

    const-string v0, "NVE"

    iput-object v0, v11, Ld8/f;->c:Ljava/lang/String;

    goto :goto_11

    :cond_1e
    iput v4, v11, Ld8/f;->a:I

    const-string v0, "NV"

    iput-object v0, v11, Ld8/f;->c:Ljava/lang/String;

    goto :goto_11

    :cond_1f
    iput v4, v11, Ld8/f;->a:I

    const-string v0, "LVE"

    iput-object v0, v11, Ld8/f;->c:Ljava/lang/String;

    goto :goto_11

    :cond_20
    const/4 v4, 0x2

    iput v4, v11, Ld8/f;->a:I

    const-string v0, "LV"

    iput-object v0, v11, Ld8/f;->c:Ljava/lang/String;

    :goto_11
    move-object v0, v11

    :goto_12
    if-eqz v0, :cond_21

    move-object v11, v0

    goto :goto_18

    :cond_21
    move/from16 v0, v16

    const/4 v12, 0x0

    :goto_13
    if-gt v12, v0, :cond_25

    add-int v9, v12, v0

    div-int/lit8 v14, v9, 0x2

    sget-object v4, Ld8/c;->a:[C

    aget-char v4, v4, v14

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v13, v4}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    if-nez v9, :cond_22

    goto :goto_15

    :cond_22
    if-lez v9, :cond_23

    add-int/lit8 v12, v14, 0x1

    goto :goto_14

    :cond_23
    add-int/lit8 v0, v14, -0x1

    :goto_14
    const/4 v4, 0x2

    goto :goto_13

    :cond_24
    move v3, v4

    :cond_25
    :goto_15
    if-gez v9, :cond_26

    add-int/lit8 v14, v14, -0x1

    :cond_26
    :goto_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x0

    :goto_17
    sget-object v9, Ld8/c;->b:[[B

    aget-object v9, v9, v14

    array-length v10, v9

    if-ge v4, v10, :cond_27

    aget-byte v9, v9, v4

    if-eqz v9, :cond_27

    int-to-short v9, v9

    const v10, 0xffff

    and-int/2addr v9, v10

    int-to-char v9, v9

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_17

    :cond_27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v4, "pinyin.toString()"

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v11, Ld8/f;->c:Ljava/lang/String;

    :goto_18
    iget v0, v11, Ld8/f;->a:I

    const/4 v4, 0x2

    if-ne v0, v4, :cond_2a

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_28

    move v0, v3

    goto :goto_19

    :cond_28
    const/4 v0, 0x0

    :goto_19
    if-eqz v0, :cond_29

    invoke-static {v5, v1, v7}, Ld8/b;->a(Ljava/lang/StringBuilder;Ljava/util/ArrayList;I)V

    :cond_29
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v7, v4

    goto :goto_1b

    :cond_2a
    if-eq v7, v0, :cond_2c

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_2b

    move v0, v3

    goto :goto_1a

    :cond_2b
    const/4 v0, 0x0

    :goto_1a
    if-eqz v0, :cond_2c

    invoke-static {v5, v1, v7}, Ld8/b;->a(Ljava/lang/StringBuilder;Ljava/util/ArrayList;I)V

    :cond_2c
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v7, v11, Ld8/f;->a:I

    :goto_1b
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, p1

    move v4, v3

    const/4 v3, 0x0

    goto/16 :goto_1

    :cond_2d
    move v3, v4

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_2e

    goto :goto_1c

    :cond_2e
    const/4 v3, 0x0

    :goto_1c
    if-eqz v3, :cond_2f

    invoke-static {v5, v1, v7}, Ld8/b;->a(Ljava/lang/StringBuilder;Ljava/util/ArrayList;I)V

    :cond_2f
    :goto_1d
    return-object v1
.end method
