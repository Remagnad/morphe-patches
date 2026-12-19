.class public abstract Lcom/honeyspace/ui/common/widget/BaseData;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/widget/BaseData$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/widget/BaseData$Companion;

.field public static final SHORTCUT_DEFAULT_SPAN:Ljava/lang/String; = "1x1"

.field public static final UNLOADED_SPAN:Ljava/lang/String; = "unloaded"


# instance fields
.field private componentName:Landroid/content/ComponentName;

.field private description:Ljava/lang/CharSequence;

.field private drawable:Landroid/graphics/drawable/Drawable;

.field private label:Ljava/lang/CharSequence;

.field private span:Ljava/lang/CharSequence;

.field private userHandle:Landroid/os/UserHandle;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/widget/BaseData$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/widget/BaseData$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/widget/BaseData;->Companion:Lcom/honeyspace/ui/common/widget/BaseData$Companion;

    return-void
.end method

.method public constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;Landroid/content/ComponentName;Landroid/os/UserHandle;)V
    .locals 1

    const-string v0, "label"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "span"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "componentName"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userHandle"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/BaseData;->label:Ljava/lang/CharSequence;

    .line 3
    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/BaseData;->span:Ljava/lang/CharSequence;

    .line 4
    iput-object p3, p0, Lcom/honeyspace/ui/common/widget/BaseData;->drawable:Landroid/graphics/drawable/Drawable;

    .line 5
    iput-object p4, p0, Lcom/honeyspace/ui/common/widget/BaseData;->description:Ljava/lang/CharSequence;

    .line 6
    iput-object p5, p0, Lcom/honeyspace/ui/common/widget/BaseData;->componentName:Landroid/content/ComponentName;

    .line 7
    iput-object p6, p0, Lcom/honeyspace/ui/common/widget/BaseData;->userHandle:Landroid/os/UserHandle;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;Landroid/content/ComponentName;Landroid/os/UserHandle;ILkotlin/jvm/internal/f;)V
    .locals 7

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    const-string p1, ""

    :cond_0
    move-object v1, p1

    and-int/lit8 p1, p7, 0x2

    if-eqz p1, :cond_1

    const-string p2, "unloaded"

    :cond_1
    move-object v2, p2

    and-int/lit8 p1, p7, 0x4

    const/4 p2, 0x0

    if-eqz p1, :cond_2

    move-object v3, p2

    goto :goto_0

    :cond_2
    move-object v3, p3

    :goto_0
    and-int/lit8 p1, p7, 0x8

    if-eqz p1, :cond_3

    move-object v4, p2

    goto :goto_1

    :cond_3
    move-object v4, p4

    :goto_1
    move-object v0, p0

    move-object v5, p5

    move-object v6, p6

    .line 8
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/widget/BaseData;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/graphics/drawable/Drawable;Ljava/lang/CharSequence;Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    return-void
.end method


# virtual methods
.method public final getComponentName()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/BaseData;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final getDescription()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/BaseData;->description:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public final getDrawable()Landroid/graphics/drawable/Drawable;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/BaseData;->drawable:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final getLabel()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/BaseData;->label:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public final getSpan()Ljava/lang/CharSequence;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/BaseData;->span:Ljava/lang/CharSequence;

    return-object p0
.end method

.method public final getUserHandle()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/BaseData;->userHandle:Landroid/os/UserHandle;

    return-object p0
.end method

.method public final setComponentName(Landroid/content/ComponentName;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/BaseData;->componentName:Landroid/content/ComponentName;

    return-void
.end method

.method public final setDescription(Ljava/lang/CharSequence;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/BaseData;->description:Ljava/lang/CharSequence;

    return-void
.end method

.method public final setDrawable(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/BaseData;->drawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public final setLabel(Ljava/lang/CharSequence;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/BaseData;->label:Ljava/lang/CharSequence;

    return-void
.end method

.method public final setSpan(Ljava/lang/CharSequence;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/BaseData;->span:Ljava/lang/CharSequence;

    return-void
.end method

.method public final setUserHandle(Landroid/os/UserHandle;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/BaseData;->userHandle:Landroid/os/UserHandle;

    return-void
.end method
