.class public final Landroidx/picker/model/AppData$GroupAppDataBuilder;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/picker/model/AppData$GroupAppDataBuilder;->a:Ljava/lang/String;

    .line 7
    sget-object p1, Lnm/o;->e:Lnm/o;

    iput-object p1, p0, Landroidx/picker/model/AppData$GroupAppDataBuilder;->c:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lo2/b;)V
    .locals 1

    const-string v0, "appData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p1, Lo2/b;->a:Ln2/c;

    iget-object v0, v0, Ln2/c;->h:Ljava/lang/String;

    .line 2
    invoke-direct {p0, v0}, Landroidx/picker/model/AppData$GroupAppDataBuilder;-><init>(Ljava/lang/String;)V

    .line 3
    iget-object v0, p1, Lo2/b;->b:Ljava/lang/String;

    iput-object v0, p0, Landroidx/picker/model/AppData$GroupAppDataBuilder;->b:Ljava/lang/String;

    const-string v0, "datas"

    .line 4
    iget-object p1, p1, Lo2/b;->c:Ljava/util/List;

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    iput-object p1, p0, Landroidx/picker/model/AppData$GroupAppDataBuilder;->c:Ljava/util/List;

    return-void
.end method
