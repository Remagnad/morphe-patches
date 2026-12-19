.class public final Lg6/c;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lg6/b;

.field public final b:Lg6/b;

.field public final c:F

.field public final d:F

.field public final e:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    const v4, 0x7f040061

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Lg6/b;

    invoke-direct {v1}, Lg6/b;-><init>()V

    iput-object v1, v0, Lg6/c;->b:Lg6/b;

    new-instance v8, Lg6/b;

    invoke-direct {v8}, Lg6/b;-><init>()V

    iget v1, v8, Lg6/b;->e:I

    const/4 v9, 0x2

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v1, :cond_4

    const-string v2, "badge"

    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v5

    if-eq v5, v9, :cond_1

    if-ne v5, v10, :cond_0

    :cond_1
    if-ne v5, v9, :cond_3

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-static {v3}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v1
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-interface {v1}, Landroid/util/AttributeSet;->getStyleAttribute()I

    move-result v2

    move-object v3, v1

    goto :goto_0

    :cond_2
    :try_start_1
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Must have a <"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "> start tag"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v2, "No start tag found"

    invoke-direct {v0, v2}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception v0

    new-instance v2, Landroid/content/res/Resources$NotFoundException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Can\'t load badge resource ID #0x"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw v2

    :cond_4
    const/4 v1, 0x0

    move-object v3, v1

    move v2, v11

    :goto_0
    if-nez v2, :cond_5

    const v1, 0x7f1405a1

    move v5, v1

    goto :goto_1

    :cond_5
    move v5, v2

    :goto_1
    sget-object v6, Ld6/a;->c:[I

    new-array v12, v11, [I

    move-object/from16 v1, p1

    move-object v2, v3

    move-object v3, v6

    move-object v6, v12

    invoke-static/range {v1 .. v6}, Ltm/a;->c0(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070412

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    invoke-virtual {v1, v9, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    int-to-float v3, v3

    iput v3, v0, Lg6/c;->c:F

    const v3, 0x7f070411

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    const/4 v4, 0x4

    invoke-virtual {v1, v4, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    int-to-float v3, v3

    iput v3, v0, Lg6/c;->e:F

    const v3, 0x7f070417

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    const/4 v3, 0x5

    invoke-virtual {v1, v3, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    int-to-float v2, v2

    iput v2, v0, Lg6/c;->d:F

    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    iget v5, v8, Lg6/b;->j:I

    const/4 v6, -0x2

    if-ne v5, v6, :cond_6

    const/16 v5, 0xff

    :cond_6
    iput v5, v2, Lg6/b;->j:I

    iget-object v5, v8, Lg6/b;->n:Ljava/lang/CharSequence;

    if-nez v5, :cond_7

    const v5, 0x7f130167

    invoke-virtual {v7, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    :cond_7
    iput-object v5, v2, Lg6/b;->n:Ljava/lang/CharSequence;

    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    iget v5, v8, Lg6/b;->o:I

    if-nez v5, :cond_8

    const v5, 0x7f110005

    :cond_8
    iput v5, v2, Lg6/b;->o:I

    iget v5, v8, Lg6/b;->p:I

    if-nez v5, :cond_9

    const v5, 0x7f130174

    :cond_9
    iput v5, v2, Lg6/b;->p:I

    iget-object v5, v8, Lg6/b;->r:Ljava/lang/Boolean;

    if-eqz v5, :cond_b

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_a

    goto :goto_2

    :cond_a
    move v5, v11

    goto :goto_3

    :cond_b
    :goto_2
    move v5, v10

    :goto_3
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iput-object v5, v2, Lg6/b;->r:Ljava/lang/Boolean;

    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    iget v5, v8, Lg6/b;->l:I

    const/16 v12, 0x8

    if-ne v5, v6, :cond_c

    invoke-virtual {v1, v12, v4}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    :cond_c
    iput v5, v2, Lg6/b;->l:I

    iget v2, v8, Lg6/b;->k:I

    const/16 v5, 0x9

    if-eq v2, v6, :cond_d

    iget-object v6, v0, Lg6/c;->b:Lg6/b;

    iput v2, v6, Lg6/b;->k:I

    goto :goto_4

    :cond_d
    invoke-virtual {v1, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_e

    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    invoke-virtual {v1, v5, v11}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v6

    iput v6, v2, Lg6/b;->k:I

    goto :goto_4

    :cond_e
    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    const/4 v6, -0x1

    iput v6, v2, Lg6/b;->k:I

    :goto_4
    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    iget-object v6, v8, Lg6/b;->h:Ljava/lang/Integer;

    if-nez v6, :cond_f

    invoke-static {v7, v1, v11}, Lk9/a;->E(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v6

    goto :goto_5

    :cond_f
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :goto_5
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    iput-object v6, v2, Lg6/b;->h:Ljava/lang/Integer;

    iget-object v2, v8, Lg6/b;->i:Ljava/lang/Integer;

    const/4 v13, 0x7

    const/4 v14, 0x6

    if-eqz v2, :cond_10

    iget-object v3, v0, Lg6/c;->b:Lg6/b;

    iput-object v2, v3, Lg6/b;->i:Ljava/lang/Integer;

    goto/16 :goto_7

    :cond_10
    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v15

    if-eqz v15, :cond_11

    iget-object v3, v0, Lg6/c;->b:Lg6/b;

    invoke-static {v7, v1, v2}, Lk9/a;->E(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, v3, Lg6/b;->i:Ljava/lang/Integer;

    goto :goto_7

    :cond_11
    sget-object v15, Ld/a;->z:[I

    const v6, 0x7f140364

    invoke-virtual {v7, v6, v15}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v15

    const/4 v6, 0x0

    invoke-virtual {v15, v11, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    invoke-static {v7, v15, v2}, Lk9/a;->E(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    move-result-object v2

    invoke-static {v7, v15, v4}, Lk9/a;->E(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    invoke-static {v7, v15, v3}, Lk9/a;->E(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    invoke-virtual {v15, v9, v11}, Landroid/content/res/TypedArray;->getInt(II)I

    invoke-virtual {v15, v10, v10}, Landroid/content/res/TypedArray;->getInt(II)I

    const/16 v3, 0xc

    invoke-virtual {v15, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_12

    goto :goto_6

    :cond_12
    const/16 v3, 0xa

    :goto_6
    invoke-virtual {v15, v3, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    invoke-virtual {v15, v3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    const/16 v3, 0xe

    invoke-virtual {v15, v3, v11}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    invoke-static {v7, v15, v14}, Lk9/a;->E(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;

    invoke-virtual {v15, v13, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    invoke-virtual {v15, v12, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    invoke-virtual {v15, v5, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    invoke-virtual {v15}, Landroid/content/res/TypedArray;->recycle()V

    sget-object v3, Ld6/a;->x:[I

    const v4, 0x7f140364

    invoke-virtual {v7, v4, v3}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v3

    invoke-virtual {v3, v11}, Landroid/content/res/TypedArray;->hasValue(I)Z

    invoke-virtual {v3, v11, v6}, Landroid/content/res/TypedArray;->getFloat(IF)F

    invoke-virtual {v3}, Landroid/content/res/TypedArray;->recycle()V

    iget-object v3, v0, Lg6/c;->b:Lg6/b;

    invoke-virtual {v2}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, v3, Lg6/b;->i:Ljava/lang/Integer;

    :goto_7
    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    iget-object v3, v8, Lg6/b;->q:Ljava/lang/Integer;

    if-nez v3, :cond_13

    const v3, 0x800035

    invoke-virtual {v1, v10, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v3

    goto :goto_8

    :cond_13
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_8
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v2, Lg6/b;->q:Ljava/lang/Integer;

    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    iget-object v3, v8, Lg6/b;->s:Ljava/lang/Integer;

    if-nez v3, :cond_14

    invoke-virtual {v1, v14, v11}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v3

    goto :goto_9

    :cond_14
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_9
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v2, Lg6/b;->s:Ljava/lang/Integer;

    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    iget-object v3, v8, Lg6/b;->t:Ljava/lang/Integer;

    if-nez v3, :cond_15

    const/16 v4, 0xa

    invoke-virtual {v1, v4, v11}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v3

    goto :goto_a

    :cond_15
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_a
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v2, Lg6/b;->t:Ljava/lang/Integer;

    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    iget-object v3, v8, Lg6/b;->u:Ljava/lang/Integer;

    if-nez v3, :cond_16

    iget-object v3, v2, Lg6/b;->s:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v13, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v3

    goto :goto_b

    :cond_16
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_b
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v2, Lg6/b;->u:Ljava/lang/Integer;

    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    iget-object v3, v8, Lg6/b;->v:Ljava/lang/Integer;

    if-nez v3, :cond_17

    iget-object v3, v2, Lg6/b;->t:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/16 v4, 0xb

    invoke-virtual {v1, v4, v3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result v3

    goto :goto_c

    :cond_17
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_c
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v2, Lg6/b;->v:Ljava/lang/Integer;

    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    iget-object v3, v8, Lg6/b;->w:Ljava/lang/Integer;

    if-nez v3, :cond_18

    move v3, v11

    goto :goto_d

    :cond_18
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :goto_d
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v2, Lg6/b;->w:Ljava/lang/Integer;

    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    iget-object v3, v8, Lg6/b;->x:Ljava/lang/Integer;

    if-nez v3, :cond_19

    goto :goto_e

    :cond_19
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v11

    :goto_e
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v2, Lg6/b;->x:Ljava/lang/Integer;

    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    iget-object v1, v8, Lg6/b;->m:Ljava/util/Locale;

    if-nez v1, :cond_1a

    iget-object v1, v0, Lg6/c;->b:Lg6/b;

    sget-object v2, Ljava/util/Locale$Category;->FORMAT:Ljava/util/Locale$Category;

    invoke-static {v2}, Ljava/util/Locale;->getDefault(Ljava/util/Locale$Category;)Ljava/util/Locale;

    move-result-object v2

    iput-object v2, v1, Lg6/b;->m:Ljava/util/Locale;

    goto :goto_f

    :cond_1a
    iget-object v2, v0, Lg6/c;->b:Lg6/b;

    iput-object v1, v2, Lg6/b;->m:Ljava/util/Locale;

    :goto_f
    iput-object v8, v0, Lg6/c;->a:Lg6/b;

    return-void
.end method
