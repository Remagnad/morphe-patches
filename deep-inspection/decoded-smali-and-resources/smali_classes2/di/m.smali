.class public final Ldi/m;
.super Lorg/xml/sax/helpers/DefaultHandler;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Z

.field public i:Ljava/lang/String;

.field public j:Ldi/h;

.field public final k:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Lorg/xml/sax/helpers/DefaultHandler;-><init>()V

    const-string v0, "AppsEdge.AppsEdgeXmlParser"

    iput-object v0, p0, Ldi/m;->e:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Ldi/m;->i:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldi/m;->k:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final characters([CII)V
    .locals 2

    iget-boolean v0, p0, Ldi/m;->h:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Ldi/m;->i:Ljava/lang/String;

    new-instance v1, Ljava/lang/String;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-direct {v1, p1, p2, p3}, Ljava/lang/String;-><init>([CII)V

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ldi/m;->i:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public final endElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string p1, "localName"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Ldi/m;->h:Z

    const-string p1, "type"

    const/4 p3, 0x1

    invoke-static {p2, p1, p3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Ldi/m;->j:Ldi/h;

    if-nez p1, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object p0, p0, Ldi/m;->i:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p1, Ldi/h;->c:I

    goto/16 :goto_0

    :cond_1
    const-string p1, "pos"

    invoke-static {p2, p1, p3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Ldi/m;->j:Ldi/h;

    if-nez p1, :cond_2

    goto/16 :goto_0

    :cond_2
    iget-object p0, p0, Ldi/m;->i:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p1, Ldi/h;->d:I

    goto/16 :goto_0

    :cond_3
    const-string p1, "id"

    invoke-static {p2, p1, p3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Ldi/m;->j:Ldi/h;

    if-nez p1, :cond_4

    goto/16 :goto_0

    :cond_4
    iget-object p0, p0, Ldi/m;->i:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p1, Ldi/h;->a:I

    goto/16 :goto_0

    :cond_5
    const-string p1, "app_info_array"

    invoke-static {p2, p1, p3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    const-string v0, "<set-?>"

    if-eqz p1, :cond_7

    iget-object p1, p0, Ldi/m;->j:Ldi/h;

    if-nez p1, :cond_6

    goto/16 :goto_0

    :cond_6
    iget-object p0, p0, Ldi/m;->i:Ljava/lang/String;

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p0, p1, Ldi/h;->g:Ljava/lang/String;

    goto/16 :goto_0

    :cond_7
    const-string p1, "color_index"

    invoke-static {p2, p1, p3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_9

    iget-object p1, p0, Ldi/m;->j:Ldi/h;

    if-nez p1, :cond_8

    goto/16 :goto_0

    :cond_8
    iget-object p0, p0, Ldi/m;->i:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p1, Ldi/h;->j:I

    goto/16 :goto_0

    :cond_9
    const-string p1, "custom_color"

    invoke-static {p2, p1, p3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Ldi/m;->j:Ldi/h;

    if-nez p1, :cond_a

    goto :goto_0

    :cond_a
    iget-object p0, p0, Ldi/m;->i:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p1, Ldi/h;->k:I

    goto :goto_0

    :cond_b
    const-string p1, "container_id"

    invoke-static {p2, p1, p3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_d

    iget-object p1, p0, Ldi/m;->j:Ldi/h;

    if-nez p1, :cond_c

    goto :goto_0

    :cond_c
    iget-object p0, p0, Ldi/m;->i:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p1, Ldi/h;->h:I

    goto :goto_0

    :cond_d
    const-string p1, "intent"

    invoke-static {p2, p1, p3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_f

    iget-object p1, p0, Ldi/m;->j:Ldi/h;

    if-nez p1, :cond_e

    goto :goto_0

    :cond_e
    iget-object p0, p0, Ldi/m;->i:Ljava/lang/String;

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p0, p1, Ldi/h;->i:Ljava/lang/String;

    goto :goto_0

    :cond_f
    const-string p1, "component_name"

    invoke-static {p2, p1, p3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Ldi/m;->j:Ldi/h;

    if-nez p1, :cond_10

    goto :goto_0

    :cond_10
    iget-object p0, p0, Ldi/m;->i:Ljava/lang/String;

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p0, p1, Ldi/h;->e:Ljava/lang/String;

    goto :goto_0

    :cond_11
    const-string p1, "user_id"

    invoke-static {p2, p1, p3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_13

    iget-object p1, p0, Ldi/m;->j:Ldi/h;

    if-nez p1, :cond_12

    goto :goto_0

    :cond_12
    iget-object p0, p0, Ldi/m;->i:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    iput p0, p1, Ldi/h;->f:I

    :cond_13
    :goto_0
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ldi/m;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final startElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/xml/sax/Attributes;)V
    .locals 15

    move-object v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    const-string v3, "localName"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "attributes"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x1

    iput-boolean v3, v0, Ldi/m;->h:Z

    const-string v4, ""

    iput-object v4, v0, Ldi/m;->i:Ljava/lang/String;

    const-string v4, "app"

    invoke-static {v1, v4, v3}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ldi/h;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0x7ff

    move-object v3, v1

    invoke-direct/range {v3 .. v14}, Ldi/h;-><init>(ILjava/lang/String;IILjava/lang/String;IILjava/lang/String;III)V

    iput-object v1, v0, Ldi/m;->j:Ldi/h;

    const-string v3, "name"

    invoke-interface {v2, v3}, Lorg/xml/sax/Attributes;->getValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "attributes.getValue(GenerateXML.INFO)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v1, Ldi/h;->b:Ljava/lang/String;

    iget-object v1, v0, Ldi/m;->k:Ljava/util/ArrayList;

    iget-object v0, v0, Ldi/m;->j:Ldi/h;

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
