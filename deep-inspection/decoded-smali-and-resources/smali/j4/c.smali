.class public Lj4/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lk/j;
.implements Landroidx/appcompat/widget/w0;
.implements Landroidx/appcompat/widget/q;
.implements Ly0/x;
.implements Ly0/f;
.implements Lt2/d;
.implements Lz0/u;
.implements Lt6/a;


# instance fields
.field public final synthetic e:I

.field public h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lj4/c;->e:I

    iput-object p2, p0, Lj4/c;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/recyclerview/widget/m0;)V
    .locals 2

    const/16 v0, 0xa

    iput v0, p0, Lj4/c;->e:I

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Landroid/view/GestureDetector;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;Landroid/os/Handler;)V

    iput-object v0, p0, Lj4/c;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup;)V
    .locals 1

    const/16 v0, 0x11

    iput v0, p0, Lj4/c;->e:I

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 11
    iput-object p1, p0, Lj4/c;->h:Ljava/lang/Object;

    return-void

    .line 12
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "host must be non-null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public constructor <init>(Landroidx/datastore/preferences/protobuf/o;)V
    .locals 1

    const/16 v0, 0xd

    iput v0, p0, Lj4/c;->e:I

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    sget-object v0, Landroidx/datastore/preferences/protobuf/b0;->a:Ljava/nio/charset/Charset;

    if-eqz p1, :cond_0

    iput-object p1, p0, Lj4/c;->h:Ljava/lang/Object;

    .line 8
    iput-object p0, p1, Landroidx/datastore/preferences/protobuf/o;->c:Lj4/c;

    return-void

    .line 9
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "output"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public constructor <init>(Li4/e;)V
    .locals 0

    const/16 p1, 0x8

    iput p1, p0, Lj4/c;->e:I

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance p1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p1, p0, Lj4/c;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/ClassLoader;)V
    .locals 1

    const/16 v0, 0x17

    iput v0, p0, Lj4/c;->e:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lj4/c;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 1

    const/16 v0, 0x10

    iput v0, p0, Lj4/c;->e:I

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lj4/c;->h:Ljava/lang/Object;

    .line 15
    sget-object p0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, p0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-void
.end method

.method public static g(Ljava/lang/String;Lj4/b;Z)Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "lottie_cache_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "\\W+"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p1, Lj4/b;->e:Ljava/lang/String;

    if-eqz p2, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, ".temp"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final A(IJ)V
    .locals 3

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    const/4 v0, 0x1

    shl-long v0, p2, v0

    const/16 v2, 0x3f

    shr-long/2addr p2, v2

    xor-long/2addr p2, v0

    invoke-virtual {p0, p1, p2, p3}, Landroidx/datastore/preferences/protobuf/o;->X(IJ)V

    return-void
.end method

.method public final B(Ljava/lang/String;Ljava/io/InputStream;Lj4/b;)Ljava/io/File;
    .locals 2

    const/4 v0, 0x1

    invoke-static {p1, p3, v0}, Lj4/c;->g(Ljava/lang/String;Lj4/b;Z)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/io/File;

    invoke-virtual {p0}, Lj4/c;->i()Ljava/io/File;

    move-result-object p0

    invoke-direct {p3, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 p1, 0x400

    :try_start_1
    new-array p1, p1, [B

    :goto_0
    invoke-virtual {p2, p1}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    return-object p3

    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p0

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    throw p0
.end method

.method public final C(II)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0, p1, p2}, Landroidx/datastore/preferences/protobuf/o;->V(II)V

    return-void
.end method

.method public final D(IJ)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0, p1, p2, p3}, Landroidx/datastore/preferences/protobuf/o;->X(IJ)V

    return-void
.end method

.method public final a(Landroid/view/View;)Z
    .locals 2

    check-cast p1, Landroidx/viewpager2/widget/ViewPager2;

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Lw3/l;

    invoke-virtual {p1}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result p1

    const/4 v0, 0x1

    sub-int/2addr p1, v0

    iget-object p0, p0, Lw3/l;->l:Landroidx/viewpager2/widget/ViewPager2;

    iget-boolean v1, p0, Landroidx/viewpager2/widget/ViewPager2;->x:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0, p1, v0}, Landroidx/viewpager2/widget/ViewPager2;->c(IZ)V

    :cond_0
    return v0
.end method

.method public final b(ILjava/lang/Object;)V
    .locals 1

    sget-object v0, Luh/a;->o:Le2/b;

    invoke-virtual {v0, p1, p2}, Le2/b;->b(ILjava/lang/Object;)V

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/profileinstaller/ProfileInstallReceiver;

    invoke-virtual {p0, p1}, Landroid/content/BroadcastReceiver;->setResultCode(I)V

    return-void
.end method

.method public final c(Landroid/graphics/Typeface;)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Lr6/d;

    invoke-virtual {p0, p1}, Lr6/d;->m(Landroid/graphics/Typeface;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lr6/d;->i(Z)V

    :cond_0
    return-void
.end method

.method public d(I)V
    .locals 0

    return-void
.end method

.method public e(I)V
    .locals 0

    return-void
.end method

.method public final f(Landroid/view/View;Ly0/y1;)Ly0/y1;
    .locals 4

    iget-object p1, p2, Ly0/y1;->a:Ly0/w1;

    iget v0, p0, Lj4/c;->e:I

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_5

    :sswitch_0
    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p0}, Ly0/k0;->b(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iget-object v0, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->E:Ly0/y1;

    invoke-static {v0, p2}, Lx0/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iput-object p2, p0, Lcom/google/android/material/appbar/CollapsingToolbarLayout;->E:Ly0/y1;

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_1
    invoke-virtual {p1}, Ly0/w1;->c()Ly0/y1;

    move-result-object p0

    return-object p0

    :sswitch_1
    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iget-object v0, p0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->v:Ly0/y1;

    invoke-static {v0, p2}, Lx0/c;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    iput-object p2, p0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->v:Ly0/y1;

    invoke-virtual {p2}, Ly0/y1;->d()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_2

    move v0, v1

    goto :goto_1

    :cond_2
    move v0, v2

    :goto_1
    iput-boolean v0, p0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->w:Z

    if-nez v0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    move v1, v2

    :goto_2
    invoke-virtual {p0, v1}, Landroid/view/View;->setWillNotDraw(Z)V

    invoke-virtual {p1}, Ly0/w1;->j()Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    :goto_3
    if-ge v2, v0, :cond_6

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    sget-object v3, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v1}, Ly0/k0;->b(Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lk0/f;

    iget-object v1, v1, Lk0/f;->a:Lk0/c;

    if-eqz v1, :cond_5

    invoke-virtual {p1}, Ly0/w1;->j()Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_6
    :goto_4
    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_7
    return-object p2

    :goto_5
    iget-object p1, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p1, Lj6/g;

    iget-object v0, p1, Lj6/g;->r:Lj6/f;

    if-eqz v0, :cond_8

    iget-object p1, p1, Lj6/g;->k:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    iget-object p1, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->U:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_8
    iget-object p1, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p1, Lj6/g;

    new-instance v0, Lj6/f;

    iget-object v1, p1, Lj6/g;->n:Landroid/widget/FrameLayout;

    invoke-direct {v0, v1, p2}, Lj6/f;-><init>(Landroid/widget/FrameLayout;Ly0/y1;)V

    iput-object v0, p1, Lj6/g;->r:Lj6/f;

    iget-object p1, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p1, Lj6/g;

    iget-object v0, p1, Lj6/g;->r:Lj6/f;

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {v0, p1}, Lj6/f;->e(Landroid/view/Window;)V

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Lj6/g;

    iget-object p1, p0, Lj6/g;->k:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    iget-object p0, p0, Lj6/g;->r:Lj6/f;

    iget-object p1, p1, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->U:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    return-object p2

    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_1
        0x19 -> :sswitch_0
    .end sparse-switch
.end method

.method public final h(Lk/l;Landroid/view/MenuItem;)Z
    .locals 2

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Landroidx/appcompat/widget/ActionMenuView;

    iget-object p1, p1, Landroidx/appcompat/widget/ActionMenuView;->G:Landroidx/appcompat/widget/q;

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    check-cast p0, Landroidx/appcompat/widget/ActionMenuView;

    iget-object p0, p0, Landroidx/appcompat/widget/ActionMenuView;->G:Landroidx/appcompat/widget/q;

    check-cast p0, Lj4/c;

    iget-object p1, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    iget-object p1, p1, Landroidx/appcompat/widget/Toolbar;->M:Ly0/o;

    invoke-virtual {p1, p2}, Ly0/o;->a(Landroid/view/MenuItem;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/appcompat/widget/Toolbar;

    iget-object p0, p0, Landroidx/appcompat/widget/Toolbar;->O:Landroidx/appcompat/widget/q4;

    if-eqz p0, :cond_1

    check-cast p0, Lf/v0;

    iget-object p0, p0, Lf/v0;->a:Lf/x0;

    iget-object p0, p0, Lf/x0;->b:Landroid/view/Window$Callback;

    invoke-interface {p0, v0, p2}, Landroid/view/Window$Callback;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result p0

    goto :goto_0

    :cond_1
    move p0, v0

    :goto_0
    if-eqz p0, :cond_2

    move v0, v1

    :cond_2
    return v0
.end method

.method public final i()Ljava/io/File;
    .locals 2

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Lt5/e;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lt5/e;->e:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "lottie_network_cache"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_1
    return-object v0
.end method

.method public final j()J
    .locals 4

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result p0

    int-to-long v0, p0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public final k(Lk/l;)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/appcompat/widget/ActionMenuView;

    iget-object p0, p0, Landroidx/appcompat/widget/ActionMenuView;->B:Lk/j;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lk/j;->k(Lk/l;)V

    :cond_0
    return-void
.end method

.method public final l(I)V
    .locals 1

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    move-object v0, p0

    check-cast v0, Ljava/nio/ByteBuffer;

    check-cast p0, Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Ljava/nio/Buffer;->position()I

    move-result p0

    add-int/2addr p0, p1

    invoke-virtual {v0, p0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-void
.end method

.method public final m(IZ)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0, p1, p2}, Landroidx/datastore/preferences/protobuf/o;->G(IZ)V

    return-void
.end method

.method public final n(ILandroidx/datastore/preferences/protobuf/h;)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0, p1, p2}, Landroidx/datastore/preferences/protobuf/o;->I(ILandroidx/datastore/preferences/protobuf/h;)V

    return-void
.end method

.method public final o(ID)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2, p3}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Landroidx/datastore/preferences/protobuf/o;->M(IJ)V

    return-void
.end method

.method public final p(II)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0, p1, p2}, Landroidx/datastore/preferences/protobuf/o;->O(II)V

    return-void
.end method

.method public final q(II)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0, p1, p2}, Landroidx/datastore/preferences/protobuf/o;->K(II)V

    return-void
.end method

.method public final r(IJ)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0, p1, p2, p3}, Landroidx/datastore/preferences/protobuf/o;->M(IJ)V

    return-void
.end method

.method public final s(FI)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    invoke-virtual {p0, p2, p1}, Landroidx/datastore/preferences/protobuf/o;->K(II)V

    return-void
.end method

.method public final t(ILandroidx/datastore/preferences/protobuf/d1;Ljava/lang/Object;)V
    .locals 1

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    check-cast p3, Landroidx/datastore/preferences/protobuf/b;

    const/4 v0, 0x3

    invoke-virtual {p0, p1, v0}, Landroidx/datastore/preferences/protobuf/o;->U(II)V

    iget-object v0, p0, Landroidx/datastore/preferences/protobuf/o;->c:Lj4/c;

    invoke-interface {p2, p3, v0}, Landroidx/datastore/preferences/protobuf/d1;->b(Ljava/lang/Object;Lj4/c;)V

    const/4 p2, 0x4

    invoke-virtual {p0, p1, p2}, Landroidx/datastore/preferences/protobuf/o;->U(II)V

    return-void
.end method

.method public final u(II)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0, p1, p2}, Landroidx/datastore/preferences/protobuf/o;->O(II)V

    return-void
.end method

.method public final v(IJ)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0, p1, p2, p3}, Landroidx/datastore/preferences/protobuf/o;->X(IJ)V

    return-void
.end method

.method public final w(ILandroidx/datastore/preferences/protobuf/d1;Ljava/lang/Object;)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    check-cast p3, Landroidx/datastore/preferences/protobuf/b;

    invoke-virtual {p0, p1, p3, p2}, Landroidx/datastore/preferences/protobuf/o;->Q(ILandroidx/datastore/preferences/protobuf/b;Landroidx/datastore/preferences/protobuf/d1;)V

    return-void
.end method

.method public final x(II)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0, p1, p2}, Landroidx/datastore/preferences/protobuf/o;->K(II)V

    return-void
.end method

.method public final y(IJ)V
    .locals 0

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    invoke-virtual {p0, p1, p2, p3}, Landroidx/datastore/preferences/protobuf/o;->M(IJ)V

    return-void
.end method

.method public final z(II)V
    .locals 1

    iget-object p0, p0, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Landroidx/datastore/preferences/protobuf/o;

    shl-int/lit8 v0, p2, 0x1

    shr-int/lit8 p2, p2, 0x1f

    xor-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Landroidx/datastore/preferences/protobuf/o;->V(II)V

    return-void
.end method
