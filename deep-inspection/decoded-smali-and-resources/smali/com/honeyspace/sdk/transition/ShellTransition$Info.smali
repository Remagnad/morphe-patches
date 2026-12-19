.class public Lcom/honeyspace/sdk/transition/ShellTransition$Info;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/transition/ShellTransition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Info"
.end annotation


# instance fields
.field private cornerRadius:F

.field private icon:Landroid/graphics/drawable/Drawable;

.field private iconSize:I

.field private final id:I

.field private intent:Landroid/content/Intent;

.field private isNoButtonMode:Z

.field private needContentsAnimation:Z

.field public targetView:Landroid/view/View;

.field public type:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

.field public user:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v2, v0, v1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(IILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->id:I

    return-void
.end method

.method public synthetic constructor <init>(IILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, -0x1

    .line 3
    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final getCornerRadius()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->cornerRadius:F

    return p0
.end method

.method public final getIcon()Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->icon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final getIconSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->iconSize:I

    return p0
.end method

.method public final getId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->id:I

    return p0
.end method

.method public final getIntent()Landroid/content/Intent;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->intent:Landroid/content/Intent;

    return-object p0
.end method

.method public final getNeedContentsAnimation()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->needContentsAnimation:Z

    return p0
.end method

.method public final getTargetView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->targetView:Landroid/view/View;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "targetView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getType()Lcom/honeyspace/sdk/transition/ShellTransition$Type;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->type:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "type"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getUser()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->user:Landroid/os/UserHandle;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "user"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final isNoButtonMode()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->isNoButtonMode:Z

    return p0
.end method

.method public setCornerRadius(F)Lcom/honeyspace/sdk/transition/ShellTransition$Info;
    .locals 0

    .line 2
    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->cornerRadius:F

    return-object p0
.end method

.method public final setCornerRadius(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->cornerRadius:F

    return-void
.end method

.method public final setIcon(Landroid/graphics/drawable/Drawable;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->icon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final setIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->icon:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public final setIconSize(I)Lcom/honeyspace/sdk/transition/ShellTransition$Info;
    .locals 0

    .line 2
    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->iconSize:I

    return-object p0
.end method

.method public final setIconSize(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->iconSize:I

    return-void
.end method

.method public final setIntent(Landroid/content/Intent;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;
    .locals 1

    const-string v0, "intent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->intent:Landroid/content/Intent;

    return-object p0
.end method

.method public final setIntent(Landroid/content/Intent;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->intent:Landroid/content/Intent;

    return-void
.end method

.method public final setIsNoButtonMode(Z)Lcom/honeyspace/sdk/transition/ShellTransition$Info;
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->isNoButtonMode:Z

    return-object p0
.end method

.method public final setNeedContentsAnimation(Z)Lcom/honeyspace/sdk/transition/ShellTransition$Info;
    .locals 0

    .line 2
    iput-boolean p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->needContentsAnimation:Z

    return-object p0
.end method

.method public final setNeedContentsAnimation(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->needContentsAnimation:Z

    return-void
.end method

.method public final setNoButtonMode(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->isNoButtonMode:Z

    return-void
.end method

.method public setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setTargetView(Landroid/view/View;)V

    return-object p0
.end method

.method public final setTargetView(Landroid/view/View;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->targetView:Landroid/view/View;

    return-void
.end method

.method public setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;
    .locals 1

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)V

    return-object p0
.end method

.method public final setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->type:Lcom/honeyspace/sdk/transition/ShellTransition$Type;

    return-void
.end method

.method public final setUser(Landroid/os/UserHandle;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;
    .locals 1

    const-string v0, "user"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setUser(Landroid/os/UserHandle;)V

    return-object p0
.end method

.method public final setUser(Landroid/os/UserHandle;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->user:Landroid/os/UserHandle;

    return-void
.end method
