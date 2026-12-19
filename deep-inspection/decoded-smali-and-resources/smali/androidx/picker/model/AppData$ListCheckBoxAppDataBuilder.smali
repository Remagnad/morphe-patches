.class public final Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ln2/a;
    itemType = 0x2
.end annotation


# instance fields
.field private actionIcon:Landroid/graphics/drawable/Drawable;

.field private final appInfo:Ln2/c;

.field private dimmed:Z

.field private extraLabel:Ljava/lang/String;

.field private icon:Landroid/graphics/drawable/Drawable;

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
    iput-object p1, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->appInfo:Ln2/c;

    return-void
.end method

.method public constructor <init>(Ln2/d;)V
    .locals 1

    const-string v0, "appInfoData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;-><init>(Ln2/c;)V

    .line 4
    invoke-interface {p1}, Ln2/d;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    .line 5
    invoke-interface {p1}, Ln2/d;->k()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setSubIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    .line 6
    invoke-interface {p1}, Ln2/d;->getLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    .line 7
    invoke-interface {p1}, Ln2/d;->m()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setSubLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    .line 8
    invoke-interface {p1}, Ln2/d;->i()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setExtraLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    .line 9
    invoke-interface {p1}, Ln2/d;->e()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setActionIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    .line 10
    invoke-interface {p1}, Ln2/d;->g()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setSelected(Z)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    .line 11
    invoke-interface {p1}, Ln2/d;->j()Z

    move-result p1

    invoke-virtual {p0, p1}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->setDimmed(Z)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;

    return-void
.end method


# virtual methods
.method public bridge synthetic build()Ln2/b;
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->build()Ln2/d;

    move-result-object p0

    return-object p0
.end method

.method public build()Ln2/d;
    .locals 14

    .line 2
    new-instance v13, Ln2/e;

    .line 3
    iget-object v1, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->appInfo:Ln2/c;

    const/4 v2, 0x2

    .line 4
    iget-object v3, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->icon:Landroid/graphics/drawable/Drawable;

    .line 5
    iget-object v4, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->subIcon:Landroid/graphics/drawable/Drawable;

    .line 6
    iget-object v5, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->label:Ljava/lang/String;

    .line 7
    iget-object v6, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->subLabel:Ljava/lang/String;

    .line 8
    iget-object v7, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->extraLabel:Ljava/lang/String;

    .line 9
    iget-object v8, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->actionIcon:Landroid/graphics/drawable/Drawable;

    .line 10
    iget-boolean v9, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->selected:Z

    .line 11
    iget-boolean v10, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->dimmed:Z

    const/4 v11, 0x0

    const/16 v12, 0x400

    move-object v0, v13

    .line 12
    invoke-direct/range {v0 .. v12}, Ln2/e;-><init>(Ln2/c;ILandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;ZZZI)V

    return-object v13
.end method

.method public final getAppInfo()Ln2/c;
    .locals 0

    iget-object p0, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->appInfo:Ln2/c;

    return-object p0
.end method

.method public final setActionIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;
    .locals 0

    iput-object p1, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->actionIcon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final setDimmed(Z)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;
    .locals 0

    iput-boolean p1, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->dimmed:Z

    return-object p0
.end method

.method public final setExtraLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;
    .locals 0

    iput-object p1, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->extraLabel:Ljava/lang/String;

    return-object p0
.end method

.method public final setIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;
    .locals 0

    iput-object p1, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->icon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final setLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;
    .locals 0

    iput-object p1, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final setSelected(Z)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;
    .locals 0

    iput-boolean p1, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->selected:Z

    return-object p0
.end method

.method public final setSubIcon(Landroid/graphics/drawable/Drawable;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;
    .locals 0

    iput-object p1, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->subIcon:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method public final setSubLabel(Ljava/lang/String;)Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;
    .locals 0

    iput-object p1, p0, Landroidx/picker/model/AppData$ListCheckBoxAppDataBuilder;->subLabel:Ljava/lang/String;

    return-object p0
.end method
