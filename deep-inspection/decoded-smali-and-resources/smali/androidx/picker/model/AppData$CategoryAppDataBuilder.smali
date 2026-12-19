.class public final Landroidx/picker/model/AppData$CategoryAppDataBuilder;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public b:Landroid/graphics/drawable/Drawable;

.field public c:Ljava/lang/String;

.field public d:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/picker/model/AppData$CategoryAppDataBuilder;->a:Ljava/lang/String;

    .line 8
    sget-object p1, Lnm/o;->e:Lnm/o;

    iput-object p1, p0, Landroidx/picker/model/AppData$CategoryAppDataBuilder;->d:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lo2/a;)V
    .locals 1

    const-string v0, "appData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p1, Lo2/a;->a:Ln2/c;

    iget-object v0, v0, Ln2/c;->h:Ljava/lang/String;

    .line 2
    invoke-direct {p0, v0}, Landroidx/picker/model/AppData$CategoryAppDataBuilder;-><init>(Ljava/lang/String;)V

    .line 3
    iget-object v0, p1, Lo2/a;->b:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Landroidx/picker/model/AppData$CategoryAppDataBuilder;->b:Landroid/graphics/drawable/Drawable;

    .line 4
    iget-object v0, p1, Lo2/a;->c:Ljava/lang/String;

    iput-object v0, p0, Landroidx/picker/model/AppData$CategoryAppDataBuilder;->c:Ljava/lang/String;

    const-string v0, "datas"

    .line 5
    iget-object p1, p1, Lo2/a;->d:Ljava/util/List;

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    iput-object p1, p0, Landroidx/picker/model/AppData$CategoryAppDataBuilder;->d:Ljava/util/List;

    return-void
.end method
