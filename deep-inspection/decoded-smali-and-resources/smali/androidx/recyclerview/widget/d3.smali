.class public final Landroidx/recyclerview/widget/d3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroidx/recyclerview/widget/d3;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public e:I

.field public h:I

.field public i:I

.field public j:[I

.field public k:I

.field public l:[I

.field public m:Ljava/util/List;

.field public n:Z

.field public o:Z

.field public p:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/support/v4/media/m;

    const/16 v1, 0x1d

    invoke-direct {v0, v1}, Landroid/support/v4/media/m;-><init>(I)V

    sput-object v0, Landroidx/recyclerview/widget/d3;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 3

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroidx/recyclerview/widget/d3;->e:I

    .line 4
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroidx/recyclerview/widget/d3;->h:I

    .line 5
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroidx/recyclerview/widget/d3;->i:I

    if-lez v0, :cond_0

    .line 6
    new-array v0, v0, [I

    iput-object v0, p0, Landroidx/recyclerview/widget/d3;->j:[I

    .line 7
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readIntArray([I)V

    .line 8
    :cond_0
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroidx/recyclerview/widget/d3;->k:I

    if-lez v0, :cond_1

    .line 9
    new-array v0, v0, [I

    iput-object v0, p0, Landroidx/recyclerview/widget/d3;->l:[I

    .line 10
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readIntArray([I)V

    .line 11
    :cond_1
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_2

    move v0, v2

    goto :goto_0

    :cond_2
    move v0, v1

    :goto_0
    iput-boolean v0, p0, Landroidx/recyclerview/widget/d3;->n:Z

    .line 12
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v2, :cond_3

    move v0, v2

    goto :goto_1

    :cond_3
    move v0, v1

    :goto_1
    iput-boolean v0, p0, Landroidx/recyclerview/widget/d3;->o:Z

    .line 13
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-ne v0, v2, :cond_4

    move v1, v2

    :cond_4
    iput-boolean v1, p0, Landroidx/recyclerview/widget/d3;->p:Z

    .line 14
    const-class v0, Landroidx/recyclerview/widget/c3;

    .line 15
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readArrayList(Ljava/lang/ClassLoader;)Ljava/util/ArrayList;

    move-result-object p1

    .line 16
    iput-object p1, p0, Landroidx/recyclerview/widget/d3;->m:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroidx/recyclerview/widget/d3;)V
    .locals 1

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iget v0, p1, Landroidx/recyclerview/widget/d3;->i:I

    iput v0, p0, Landroidx/recyclerview/widget/d3;->i:I

    .line 19
    iget v0, p1, Landroidx/recyclerview/widget/d3;->e:I

    iput v0, p0, Landroidx/recyclerview/widget/d3;->e:I

    .line 20
    iget v0, p1, Landroidx/recyclerview/widget/d3;->h:I

    iput v0, p0, Landroidx/recyclerview/widget/d3;->h:I

    .line 21
    iget-object v0, p1, Landroidx/recyclerview/widget/d3;->j:[I

    iput-object v0, p0, Landroidx/recyclerview/widget/d3;->j:[I

    .line 22
    iget v0, p1, Landroidx/recyclerview/widget/d3;->k:I

    iput v0, p0, Landroidx/recyclerview/widget/d3;->k:I

    .line 23
    iget-object v0, p1, Landroidx/recyclerview/widget/d3;->l:[I

    iput-object v0, p0, Landroidx/recyclerview/widget/d3;->l:[I

    .line 24
    iget-boolean v0, p1, Landroidx/recyclerview/widget/d3;->n:Z

    iput-boolean v0, p0, Landroidx/recyclerview/widget/d3;->n:Z

    .line 25
    iget-boolean v0, p1, Landroidx/recyclerview/widget/d3;->o:Z

    iput-boolean v0, p0, Landroidx/recyclerview/widget/d3;->o:Z

    .line 26
    iget-boolean v0, p1, Landroidx/recyclerview/widget/d3;->p:Z

    iput-boolean v0, p0, Landroidx/recyclerview/widget/d3;->p:Z

    .line 27
    iget-object p1, p1, Landroidx/recyclerview/widget/d3;->m:Ljava/util/List;

    iput-object p1, p0, Landroidx/recyclerview/widget/d3;->m:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final describeContents()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    iget p2, p0, Landroidx/recyclerview/widget/d3;->e:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Landroidx/recyclerview/widget/d3;->h:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Landroidx/recyclerview/widget/d3;->i:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Landroidx/recyclerview/widget/d3;->i:I

    if-lez p2, :cond_0

    iget-object p2, p0, Landroidx/recyclerview/widget/d3;->j:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    :cond_0
    iget p2, p0, Landroidx/recyclerview/widget/d3;->k:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget p2, p0, Landroidx/recyclerview/widget/d3;->k:I

    if-lez p2, :cond_1

    iget-object p2, p0, Landroidx/recyclerview/widget/d3;->l:[I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeIntArray([I)V

    :cond_1
    iget-boolean p2, p0, Landroidx/recyclerview/widget/d3;->n:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-boolean p2, p0, Landroidx/recyclerview/widget/d3;->o:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-boolean p2, p0, Landroidx/recyclerview/widget/d3;->p:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p0, p0, Landroidx/recyclerview/widget/d3;->m:Ljava/util/List;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    return-void
.end method
