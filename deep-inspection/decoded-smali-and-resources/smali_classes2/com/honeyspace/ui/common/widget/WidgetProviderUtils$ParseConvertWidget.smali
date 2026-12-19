.class public final Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/widget/WidgetProviderUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ParseConvertWidget"
.end annotation


# instance fields
.field private final drawable:Ljava/lang/String;

.field private final label:Ljava/lang/String;

.field private final packageName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "drawable"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageName"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->drawable:Ljava/lang/String;

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->label:Ljava/lang/String;

    iput-object p3, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->packageName:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->drawable:Ljava/lang/String;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->label:Ljava/lang/String;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->packageName:Ljava/lang/String;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->drawable:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;
    .locals 0

    const-string p0, "drawable"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "label"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "packageName"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->drawable:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->drawable:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->label:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->label:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->packageName:Ljava/lang/String;

    iget-object p1, p1, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->packageName:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getDrawable()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->drawable:Ljava/lang/String;

    return-object p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final getPackageName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->drawable:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->label:Ljava/lang/String;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->packageName:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->drawable:Ljava/lang/String;

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->label:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/WidgetProviderUtils$ParseConvertWidget;->packageName:Ljava/lang/String;

    const-string v2, "ParseConvertWidget(drawable="

    const-string v3, ", label="

    const-string v4, ", packageName="

    invoke-static {v2, v0, v3, v1, v4}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-static {v0, p0, v1}, Lcom/honeyspace/ui/common/parser/a;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
