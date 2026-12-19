.class public final Lcom/honeyspace/sdk/transition/CloseTarget$Value;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/transition/CloseTarget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Value"
.end annotation


# instance fields
.field private final component:Landroid/content/ComponentName;

.field private final isTargetShortcut:Z

.field private final view:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/content/ComponentName;Z)V
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->view:Landroid/view/View;

    .line 3
    iput-object p2, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->component:Landroid/content/ComponentName;

    .line 4
    iput-boolean p3, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->isTargetShortcut:Z

    return-void
.end method

.method public synthetic constructor <init>(Landroid/view/View;Landroid/content/ComponentName;ZILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    .line 5
    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/transition/CloseTarget$Value;-><init>(Landroid/view/View;Landroid/content/ComponentName;Z)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/transition/CloseTarget$Value;Landroid/view/View;Landroid/content/ComponentName;ZILjava/lang/Object;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->view:Landroid/view/View;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->component:Landroid/content/ComponentName;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->isTargetShortcut:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->copy(Landroid/view/View;Landroid/content/ComponentName;Z)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->view:Landroid/view/View;

    return-object p0
.end method

.method public final component2()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->component:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->isTargetShortcut:Z

    return p0
.end method

.method public final copy(Landroid/view/View;Landroid/content/ComponentName;Z)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 0

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/transition/CloseTarget$Value;-><init>(Landroid/view/View;Landroid/content/ComponentName;Z)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    iget-object v1, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->view:Landroid/view/View;

    iget-object v3, p1, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->view:Landroid/view/View;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->component:Landroid/content/ComponentName;

    iget-object v3, p1, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->component:Landroid/content/ComponentName;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-boolean p0, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->isTargetShortcut:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->isTargetShortcut:Z

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getComponent()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->component:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final getView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->view:Landroid/view/View;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->view:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->component:Landroid/content/ComponentName;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Landroid/content/ComponentName;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->isTargetShortcut:Z

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    :cond_1
    add-int/2addr v0, p0

    return v0
.end method

.method public final isTargetShortcut()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->isTargetShortcut:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->view:Landroid/view/View;

    iget-object v1, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->component:Landroid/content/ComponentName;

    iget-boolean p0, p0, Lcom/honeyspace/sdk/transition/CloseTarget$Value;->isTargetShortcut:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Value(view="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", component="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", isTargetShortcut="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-static {v2, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
