.class public final Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ln2/a;
    itemType = 0x5
.end annotation


# instance fields
.field private final appInfo:Ln2/c;

.field private dimmed:Z

.field private icon:Landroid/graphics/drawable/Drawable;

.field private isValueInSubLabel:Z

.field private label:Ljava/lang/String;

.field private selected:Z

.field private subIcon:Landroid/graphics/drawable/Drawable;

.field private subLabel:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ln2/c;)V
    .locals 1

    const-string v0, "appInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->appInfo:Ln2/c;

    return-void
.end method

.method public constructor <init>(Ln2/d;)V
    .locals 2

    const-string v0, "appInfoData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;-><init>(Ln2/c;)V

    .line 4
    invoke-interface {p1}, Ln2/d;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->setIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;

    .line 5
    invoke-interface {p1}, Ln2/d;->k()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->setSubIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;

    .line 6
    invoke-interface {p1}, Ln2/d;->getLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->setLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;

    .line 7
    invoke-interface {p1}, Ln2/d;->m()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Ln2/d;->h()Z

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->setSubLabel(Ljava/lang/String;Z)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;

    .line 8
    invoke-interface {p1}, Ln2/d;->g()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->setSelected(Z)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;

    .line 9
    invoke-interface {p1}, Ln2/d;->j()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->setDimmed(Z)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;

    return-void
.end method

.method public static synthetic setSubLabel$default(Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;Ljava/lang/String;ZILjava/lang/Object;)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->setSubLabel(Ljava/lang/String;Z)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public bridge synthetic build()Ln2/b;
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->build()Ln2/d;

    move-result-object p0

    return-object p0
.end method

.method public build()Ln2/d;
    .locals 14

    .line 2
    new-instance v13, Ln2/e;

    .line 3
    iget-object v1, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->appInfo:Ln2/c;

    const/4 v2, 0x5

    .line 4
    iget-object v3, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->icon:Landroid/graphics/drawable/Drawable;

    .line 5
    iget-object v4, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->subIcon:Landroid/graphics/drawable/Drawable;

    .line 6
    iget-object v5, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->label:Ljava/lang/String;

    .line 7
    iget-object v6, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->subLabel:Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x0

    .line 8
    iget-boolean v9, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->selected:Z

    .line 9
    iget-boolean v10, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->dimmed:Z

    .line 10
    iget-boolean v11, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->isValueInSubLabel:Z

    const/16 v12, 0xc0

    move-object v0, v13

    .line 11
    invoke-direct/range {v0 .. v12}, Ln2/e;-><init>(Ln2/c;ILandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZZZI)V

    return-object v13
.end method

.method public final getAppInfo()Ln2/c;
    .locals 0

    iget-object p0, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->appInfo:Ln2/c;

    return-object p0
.end method

.method public final setDimmed(Z)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;
    .locals 0

    iput-boolean p1, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->dimmed:Z

    return-object p0
.end method

.method public final setIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;
    .locals 0

    iput-object p1, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->icon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final setLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;
    .locals 0

    iput-object p1, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final setSelected(Z)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;
    .locals 0

    iput-boolean p1, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->selected:Z

    return-object p0
.end method

.method public final setSubIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;
    .locals 0

    iput-object p1, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->subIcon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final setSubLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;
    .locals 3

    .line 1
    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->setSubLabel$default(Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;Ljava/lang/String;ZILjava/lang/Object;)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;

    move-result-object p0

    return-object p0
.end method

.method public final setSubLabel(Ljava/lang/String;Z)Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;
    .locals 0

    .line 2
    iput-object p1, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->subLabel:Ljava/lang/String;

    .line 3
    iput-boolean p2, p0, Landroidx/picker/model/AppData$ListSwitchAppDataBuilder;->isValueInSubLabel:Z

    return-object p0
.end method
