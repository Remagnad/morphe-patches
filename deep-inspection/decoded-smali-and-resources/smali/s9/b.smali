.class public final Ls9/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Ljava/util/HashMap;

.field public h:I

.field public final i:Ls9/a;

.field public j:Ls9/a;

.field public k:Z


# direct methods
.method public constructor <init>()V
    .locals 104

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x3

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v14, Ls9/a;

    move-object v5, v14

    const-wide v6, 0x3fd47ae147ae147bL    # 0.32

    const-wide v8, 0x3fe3c6a7ef9db22dL    # 0.618

    const-wide v10, 0x3fc3b645a1cac083L    # 0.154

    const-wide v12, 0x3faba5e353f7ced9L    # 0.054

    const-wide/16 v15, 0x0

    move-object v3, v14

    move-wide v14, v15

    const-wide/16 v16, 0x0

    const-wide v18, 0x3fc3b645a1cac083L    # 0.154

    const/high16 v20, 0x41680000    # 14.5f

    const-wide v21, 0x3ff2e147ae147ae1L    # 1.18

    invoke-direct/range {v5 .. v22}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x4

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v14, Ls9/a;

    move-object v5, v14

    const-wide v6, 0x3fceb851eb851eb8L    # 0.24

    const-wide v8, 0x3fe69fbe76c8b439L    # 0.707

    const-wide v10, 0x3fc5c28f5c28f5c3L    # 0.17

    const-wide v12, 0x3fb2b020c49ba5e3L    # 0.073

    const-wide/16 v15, 0x0

    move-object v3, v14

    move-wide v14, v15

    const-wide/16 v16, 0x0

    const-wide v18, 0x3fc5c28f5c28f5c3L    # 0.17

    const/high16 v39, 0x41380000    # 11.5f

    const-wide v21, 0x3ff570a3d70a3d71L    # 1.34

    const/high16 v20, 0x41380000    # 11.5f

    invoke-direct/range {v5 .. v22}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x5

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v14, Ls9/a;

    move-object v5, v14

    const-wide v6, 0x3fc851eb851eb852L    # 0.19

    const-wide v8, 0x3fe92f1a9fbe76c9L    # 0.787

    const-wide v10, 0x3fca7ef9db22d0e5L    # 0.207

    const-wide v12, 0x3fb70a3d70a3d70aL    # 0.09

    const-wide/16 v15, 0x0

    move-object v3, v14

    move-wide v14, v15

    const-wide/16 v16, 0x0

    const-wide v18, 0x3fca7ef9db22d0e5L    # 0.207

    const-wide v21, 0x3ffaa7ef9db22d0eL    # 1.666

    invoke-direct/range {v5 .. v22}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x6

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ls9/a;

    move-object/from16 v24, v5

    const-wide v25, 0x3fc47ae147ae147bL    # 0.16

    const-wide v27, 0x3feb333333333333L    # 0.85

    const-wide v29, 0x3fd7ae147ae147aeL    # 0.37

    const-wide v31, 0x3fbc28f5c28f5c29L    # 0.11

    const-wide/16 v33, 0x0

    const-wide/16 v53, 0x0

    const-wide v37, 0x3fd7ae147ae147aeL    # 0.37

    const-wide v40, 0x40004bc6a7ef9db2L    # 2.037

    const-wide/16 v35, 0x0

    invoke-direct/range {v24 .. v41}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v4, 0x7

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ls9/a;

    move-object/from16 v42, v5

    const-wide v43, 0x3fc147ae147ae148L    # 0.135

    const-wide v45, 0x3febd70a3d70a3d7L    # 0.87

    const-wide/high16 v47, 0x3fe0000000000000L    # 0.5

    const-wide v49, 0x3fc0a3d70a3d70a4L    # 0.13

    const-wide/16 v51, 0x0

    const-wide/high16 v55, 0x3fe0000000000000L    # 0.5

    const/high16 v57, 0x41380000    # 11.5f

    const-wide v58, 0x40031eb851eb851fL    # 2.39

    invoke-direct/range {v42 .. v59}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    const/4 v5, 0x3

    invoke-static {v2, v5}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v6

    new-instance v5, Ls9/a;

    move-object/from16 v24, v5

    const-wide v25, 0x3fd3333333333333L    # 0.3

    const-wide v27, 0x3fd0a3d70a3d70a4L    # 0.26

    const-wide/16 v47, 0x0

    const-wide/16 v49, 0x0

    const-wide v33, 0x3f947ae147ae147bL    # 0.02

    const-wide v35, 0x3fa47ae147ae147bL    # 0.04

    const-wide/16 v55, 0x0

    const/high16 v39, 0x41680000    # 14.5f

    const-wide v40, 0x3fda3d70a3d70a3dL    # 0.41

    const-wide/16 v29, 0x0

    const-wide/16 v31, 0x0

    const-wide/16 v37, 0x0

    invoke-direct/range {v24 .. v41}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v5, 0x4

    invoke-static {v2, v5}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v6

    new-instance v5, Ls9/a;

    move-object/from16 v24, v5

    const-wide v25, 0x3fcc28f5c28f5c29L    # 0.22

    const-wide v27, 0x3fd1eb851eb851ecL    # 0.28

    const-wide v33, 0x3f9eb851eb851eb8L    # 0.03

    const-wide v35, 0x3faeb851eb851eb8L    # 0.06

    const/high16 v72, 0x41380000    # 11.5f

    const-wide v40, 0x3fdf5c28f5c28f5cL    # 0.49

    const/high16 v39, 0x41380000    # 11.5f

    invoke-direct/range {v24 .. v41}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v5, 0x5

    invoke-static {v2, v5}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v6

    new-instance v5, Ls9/a;

    move-object/from16 v57, v5

    const-wide v58, 0x3fc5c28f5c28f5c3L    # 0.17

    const-wide v60, 0x3fd70a3d70a3d70aL    # 0.36

    const-wide v66, 0x3fa1eb851eb851ecL    # 0.035

    const-wide v68, 0x3fb1eb851eb851ecL    # 0.07

    const-wide v73, 0x3fe3d70a3d70a3d7L    # 0.62

    const-wide/16 v62, 0x0

    const-wide/16 v64, 0x0

    const-wide/16 v70, 0x0

    invoke-direct/range {v57 .. v74}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ls9/a;

    move-object/from16 v42, v6

    const-wide v43, 0x3fc2f1a9fbe76c8bL    # 0.148

    const-wide v45, 0x3fda9fbe76c8b439L    # 0.416

    const-wide v51, 0x3fa4fdf3b645a1cbL    # 0.041

    const-wide v53, 0x3fb020c49ba5e354L    # 0.063

    const/high16 v57, 0x41300000    # 11.0f

    const-wide v58, 0x3fe75c28f5c28f5cL    # 0.73

    invoke-direct/range {v42 .. v59}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v2

    new-instance v14, Ls9/a;

    move-object v5, v14

    const-wide/high16 v6, 0x3fc0000000000000L    # 0.125

    const-wide v8, 0x3fdf9db22d0e5604L    # 0.494

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x0

    const-wide v15, 0x3fa916872b020c4aL    # 0.049

    move-object v4, v14

    move-wide v14, v15

    const-wide v16, 0x3fb2f1a9fbe76c8bL    # 0.074

    const-wide/16 v53, 0x0

    const/high16 v20, 0x41300000    # 11.0f

    const-wide v21, 0x3feba5e353f7ced9L    # 0.864

    const-wide/16 v18, 0x0

    invoke-direct/range {v5 .. v22}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x2

    const/4 v4, 0x4

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v5

    new-instance v4, Ls9/a;

    move-object/from16 v55, v4

    const-wide v56, 0x3fce76c8b4395810L    # 0.238

    const-wide v58, 0x3fdb4395810624ddL    # 0.426

    const-wide v60, 0x3fba5e353f7ced91L    # 0.103

    const-wide v62, 0x3fa26e978d4fdf3bL    # 0.036

    const-wide/16 v82, 0x0

    const-wide/16 v84, 0x0

    const-wide v68, 0x3fba5e353f7ced91L    # 0.103

    const/high16 v101, 0x41500000    # 13.0f

    const-wide v71, 0x3fe95810624dd2f2L    # 0.792

    const-wide/16 v66, 0x0

    const/high16 v70, 0x41500000    # 13.0f

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v4, 0x5

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v5

    new-instance v4, Ls9/a;

    move-object/from16 v55, v4

    const-wide v56, 0x3fc8d4fdf3b645a2L    # 0.194

    const-wide v58, 0x3fe1374bc6a7ef9eL    # 0.538

    const-wide v60, 0x3fc0a3d70a3d70a4L    # 0.13

    const-wide v62, 0x3fa78d4fdf3b645aL    # 0.046

    const-wide v68, 0x3fc0a3d70a3d70a4L    # 0.13

    const-wide/high16 v71, 0x3ff0000000000000L    # 1.0

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v14, Ls9/a;

    move-object v5, v14

    const-wide v6, 0x3fc47ae147ae147bL    # 0.16

    const-wide v8, 0x3fe3ef9db22d0e56L    # 0.623

    const-wide v10, 0x3fcf9db22d0e5604L    # 0.247

    const-wide v12, 0x3fb0624dd2f1a9fcL    # 0.064

    const-wide v18, 0x3fcf9db22d0e5604L    # 0.247

    const-wide v71, 0x3ff69ba5e353f7cfL    # 1.413

    const-wide/16 v15, 0x0

    move-object v3, v14

    move-wide v14, v15

    const-wide/16 v16, 0x0

    const/high16 v20, 0x41500000    # 13.0f

    const-wide v21, 0x3ff69ba5e353f7cfL    # 1.413

    invoke-direct/range {v5 .. v22}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x7

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v3, Ls9/a;

    move-object/from16 v55, v3

    const-wide v56, 0x3fc10624dd2f1aa0L    # 0.133

    const-wide v58, 0x3fe428f5c28f5c29L    # 0.63

    const-wide/high16 v60, 0x3fd0000000000000L    # 0.25

    const-wide v62, 0x3fb0a3d70a3d70a4L    # 0.065

    const-wide/high16 v68, 0x3fd0000000000000L    # 0.25

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v3, 0x8

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v14, Ls9/a;

    move-object v5, v14

    const-wide v6, 0x3fbdb22d0e560419L    # 0.116

    const-wide v8, 0x3fe7333333333333L    # 0.725

    const-wide v10, 0x3fd25e353f7ced91L    # 0.287

    const-wide v12, 0x3fb3333333333333L    # 0.075

    const-wide v18, 0x3fd25e353f7ced91L    # 0.287

    const-wide/high16 v21, 0x3ffa000000000000L    # 1.625

    const-wide/16 v15, 0x0

    move-object v3, v14

    move-wide v14, v15

    const-wide/16 v16, 0x0

    invoke-direct/range {v5 .. v22}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v3, 0x9

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v14, Ls9/a;

    move-object v5, v14

    const-wide v6, 0x3fb9db22d0e56042L    # 0.101

    const-wide v8, 0x3fe7be76c8b43958L    # 0.742

    const-wide v10, 0x3fd7be76c8b43958L    # 0.371

    const-wide v12, 0x3fb5c28f5c28f5c3L    # 0.085

    const-wide v18, 0x3fd7be76c8b43958L    # 0.371

    const-wide v21, 0x3ffdb645a1cac083L    # 1.857

    const-wide/16 v15, 0x0

    move-object v3, v14

    move-wide v14, v15

    const-wide/16 v16, 0x0

    invoke-direct/range {v5 .. v22}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v3, 0xa

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ls9/a;

    move-object/from16 v86, v5

    const-wide v87, 0x3fb74bc6a7ef9db2L    # 0.091

    const-wide v89, 0x3fea666666666666L    # 0.825

    const-wide v91, 0x3fda5e353f7ced91L    # 0.412

    const-wide v93, 0x3fb851eb851eb852L    # 0.095

    const-wide v99, 0x3fda5e353f7ced91L    # 0.412

    const-wide v102, 0x40007ae147ae147bL    # 2.06

    const-wide/16 v95, 0x0

    const-wide/16 v97, 0x0

    invoke-direct/range {v86 .. v103}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v4, 0xb

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ls9/a;

    move-object/from16 v55, v6

    const-wide v56, 0x3fb4bc6a7ef9db23L    # 0.081

    const-wide v58, 0x3fe6d916872b020cL    # 0.714

    const-wide v60, 0x3fe245a1cac08312L    # 0.571

    const-wide v62, 0x3fbb645a1cac0831L    # 0.107

    const-wide v68, 0x3fe245a1cac08312L    # 0.571

    const/high16 v101, 0x41400000    # 12.0f

    const-wide v71, 0x40028f5c28f5c28fL    # 2.32

    const/high16 v70, 0x41400000    # 12.0f

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v5, 0xc

    invoke-static {v2, v5}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ls9/a;

    move-object/from16 v86, v6

    const-wide v87, 0x3fb2f1a9fbe76c8bL    # 0.074

    const-wide v89, 0x3fe916872b020c4aL    # 0.784

    const-wide v91, 0x3fe410624dd2f1aaL    # 0.627

    const-wide v93, 0x3fbdf3b645a1cac1L    # 0.117

    const-wide v99, 0x3fe410624dd2f1aaL    # 0.627

    const-wide v102, 0x4004666666666666L    # 2.55

    invoke-direct/range {v86 .. v103}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v2, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x3

    const/4 v6, 0x4

    invoke-static {v2, v6}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v7

    new-instance v2, Ls9/a;

    move-object/from16 v55, v2

    const-wide v56, 0x3fced916872b020cL    # 0.241

    const-wide v58, 0x3fd23d70a3d70a3dL    # 0.285

    const-wide v60, 0x3fb0624dd2f1a9fcL    # 0.064

    const-wide v62, 0x3f9db22d0e560419L    # 0.029

    const-wide v68, 0x3fb0624dd2f1a9fcL    # 0.064

    const/high16 v101, 0x41500000    # 13.0f

    const-wide v71, 0x3fe14fdf3b645a1dL    # 0.541

    const/high16 v70, 0x41500000    # 13.0f

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v7, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x3

    const/4 v6, 0x5

    invoke-static {v2, v6}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v7

    new-instance v2, Ls9/a;

    move-object/from16 v55, v2

    const-wide v56, 0x3fc872b020c49ba6L    # 0.191

    const-wide v58, 0x3fd70a3d70a3d70aL    # 0.36

    const-wide v60, 0x3fb47ae147ae147bL    # 0.08

    const-wide v62, 0x3fa2f1a9fbe76c8bL    # 0.037

    const-wide v68, 0x3fb47ae147ae147bL    # 0.08

    const-wide v71, 0x3fe5db22d0e56042L    # 0.683

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v7, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x3

    const/4 v6, 0x6

    invoke-static {v2, v6}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v7

    new-instance v2, Ls9/a;

    move-object/from16 v55, v2

    const-wide v56, 0x3fc4395810624dd3L    # 0.158

    const-wide v58, 0x3fdbe76c8b439581L    # 0.436

    const-wide v60, 0x3fb8d4fdf3b645a2L    # 0.097

    const-wide v62, 0x3fa70a3d70a3d70aL    # 0.045

    const-wide v68, 0x3fb8d4fdf3b645a2L    # 0.097

    const-wide v71, 0x3fea76c8b4395810L    # 0.827

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v7, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x3

    const/4 v6, 0x7

    invoke-static {v2, v6}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v7

    new-instance v2, Ls9/a;

    move-object/from16 v55, v2

    const-wide v56, 0x3fc126e978d4fdf4L    # 0.134

    const-wide v58, 0x3fe06a7ef9db22d1L    # 0.513

    const-wide v60, 0x3fbd70a3d70a3d71L    # 0.115

    const-wide v62, 0x3fab22d0e5604189L    # 0.053

    const-wide v68, 0x3fbd70a3d70a3d71L    # 0.115

    const-wide v71, 0x3fef22d0e5604189L    # 0.973

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v7, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x3

    const/16 v6, 0x8

    invoke-static {v2, v6}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v7

    new-instance v2, Ls9/a;

    move-object/from16 v55, v2

    const-wide v56, 0x3fbdb22d0e560419L    # 0.116

    const-wide v58, 0x3fe2e978d4fdf3b6L    # 0.591

    const-wide v60, 0x3fc0e5604189374cL    # 0.132

    const-wide v62, 0x3faf3b645a1cac08L    # 0.061

    const-wide v68, 0x3fc0e5604189374cL    # 0.132

    const-wide v71, 0x3ff1eb851eb851ecL    # 1.12

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v7, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x3

    const/16 v6, 0x9

    invoke-static {v2, v6}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v6

    new-instance v2, Ls9/a;

    move-object/from16 v55, v2

    const-wide v56, 0x3fba5e353f7ced91L    # 0.103

    const-wide v58, 0x3fe54fdf3b645a1dL    # 0.666

    const-wide v60, 0x3fc3126e978d4fdfL    # 0.149

    const-wide v62, 0x3fb16872b020c49cL    # 0.068

    const-wide v68, 0x3fc3126e978d4fdfL    # 0.149

    const-wide v71, 0x3ff4395810624dd3L    # 1.264

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v6, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x3

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v6

    new-instance v2, Ls9/a;

    move-object/from16 v55, v2

    const-wide v56, 0x3fb74bc6a7ef9db2L    # 0.091

    const-wide v58, 0x3fe4c49ba5e353f8L    # 0.649

    const-wide v60, 0x3fd09374bc6a7efaL    # 0.259

    const-wide v62, 0x3fb3b645a1cac083L    # 0.077

    const-wide v68, 0x3fd09374bc6a7efaL    # 0.259

    const-wide v71, 0x3ff6d916872b020cL    # 1.428

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v6, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x3

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ls9/a;

    move-object/from16 v55, v2

    const-wide v56, 0x3fb53f7ced916873L    # 0.083

    const-wide v58, 0x3fe6d916872b020cL    # 0.714

    const-wide v60, 0x3fd23d70a3d70a3dL    # 0.285

    const-wide v62, 0x3fb5c28f5c28f5c3L    # 0.085

    const-wide v68, 0x3fd23d70a3d70a3dL    # 0.285

    const-wide v71, 0x3ff91eb851eb851fL    # 1.57

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x3

    invoke-static {v2, v5}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ls9/a;

    move-object/from16 v86, v4

    const-wide v87, 0x3fb374bc6a7ef9dbL    # 0.076

    const-wide v89, 0x3fe8fdf3b645a1cbL    # 0.781

    const-wide v91, 0x3fd3f7ced916872bL    # 0.312

    const-wide v93, 0x3fb7ced916872b02L    # 0.093

    const-wide v99, 0x3fd3f7ced916872bL    # 0.312

    const-wide v102, 0x3ffb7ced916872b0L    # 1.718

    invoke-direct/range {v86 .. v103}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x4

    invoke-static {v2, v2}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ls9/a;

    move-object v5, v2

    const-wide v6, 0x3fce76c8b4395810L    # 0.238

    const-wide v8, 0x3fd9ba5e353f7ceeL    # 0.402

    const-wide v10, 0x3fb4fdf3b645a1cbL    # 0.082

    const-wide v12, 0x3fa4fdf3b645a1cbL    # 0.041

    const-wide v18, 0x3fb4fdf3b645a1cbL    # 0.082

    const/high16 v70, 0x41680000    # 14.5f

    const-wide v21, 0x3fe872b020c49ba6L    # 0.764

    const-wide/16 v14, 0x0

    const/high16 v20, 0x41680000    # 14.5f

    invoke-direct/range {v5 .. v22}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x4

    const/4 v4, 0x5

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v5

    new-instance v2, Ls9/a;

    move-object/from16 v55, v2

    const-wide v56, 0x3fc810624dd2f1aaL    # 0.188

    const-wide v58, 0x3fe04189374bc6a8L    # 0.508

    const-wide v60, 0x3fba5e353f7ced91L    # 0.103

    const-wide v62, 0x3faa1cac083126e9L    # 0.051

    const-wide v68, 0x3fba5e353f7ced91L    # 0.103

    const-wide v71, 0x3feee147ae147ae1L    # 0.965

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x4

    const/4 v4, 0x6

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v5

    new-instance v2, Ls9/a;

    move-object v6, v2

    const-wide v7, 0x3fc47ae147ae147bL    # 0.16

    const-wide v9, 0x3fe353f7ced91687L    # 0.604

    const-wide v11, 0x3fc28f5c28f5c28fL    # 0.145

    const-wide v13, 0x3fafbe76c8b43958L    # 0.062

    const-wide v19, 0x3fc28f5c28f5c28fL    # 0.145

    const/high16 v70, 0x41380000    # 11.5f

    const-wide v22, 0x3ff2666666666666L    # 1.15

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    const/high16 v21, 0x41380000    # 11.5f

    invoke-direct/range {v6 .. v23}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x4

    const/4 v4, 0x7

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v5

    new-instance v2, Ls9/a;

    move-object v6, v2

    const-wide v7, 0x3fc10624dd2f1aa0L    # 0.133

    const-wide v9, 0x3fe48b4395810625L    # 0.642

    const-wide v11, 0x3fca9fbe76c8b439L    # 0.208

    const-wide v13, 0x3fb2f1a9fbe76c8bL    # 0.074

    const-wide v19, 0x3fca9fbe76c8b439L    # 0.208

    const-wide v22, 0x3ff599999999999aL    # 1.35

    invoke-direct/range {v6 .. v23}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x4

    const/16 v4, 0x8

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v5

    new-instance v2, Ls9/a;

    move-object v6, v2

    const-wide v7, 0x3fbd70a3d70a3d71L    # 0.115

    const-wide v9, 0x3fe7be76c8b43958L    # 0.742

    const-wide v11, 0x3fcef9db22d0e560L    # 0.242

    const-wide v13, 0x3fb5c28f5c28f5c3L    # 0.085

    const-wide v19, 0x3fcef9db22d0e560L    # 0.242

    const-wide v22, 0x3ff91eb851eb851fL    # 1.57

    invoke-direct/range {v6 .. v23}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x4

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ls9/a;

    move-object/from16 v55, v2

    const-wide v56, 0x3fb70a3d70a3d70aL    # 0.09

    const-wide v58, 0x3fe74395810624ddL    # 0.727

    const-wide v60, 0x3fdac083126e978dL    # 0.418

    const-wide v62, 0x3fbc28f5c28f5c29L    # 0.11

    const-wide v68, 0x3fdac083126e978dL    # 0.418

    const-wide/high16 v71, 0x4000000000000000L    # 2.0

    invoke-direct/range {v55 .. v72}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x4

    const/4 v4, 0x5

    invoke-static {v4, v2}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ls9/a;

    move-object v5, v4

    const-wide v6, 0x3fce147ae147ae14L    # 0.235

    const-wide v8, 0x3fd5c28f5c28f5c3L    # 0.34

    const-wide v10, 0x3fb1eb851eb851ecL    # 0.07

    const-wide v12, 0x3fa1eb851eb851ecL    # 0.035

    const-wide v18, 0x3fb1eb851eb851ecL    # 0.07

    const/high16 v88, 0x41680000    # 14.5f

    const-wide v21, 0x3fe4cccccccccccdL    # 0.65

    const-wide/16 v14, 0x0

    const-wide/16 v16, 0x0

    const/high16 v20, 0x41680000    # 14.5f

    invoke-direct/range {v5 .. v22}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x5

    invoke-static {v2, v2}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ls9/a;

    move-object/from16 v73, v2

    const-wide v74, 0x3fc851eb851eb852L    # 0.19

    const-wide v76, 0x3fdb4395810624ddL    # 0.426

    const-wide v78, 0x3fb6872b020c49baL    # 0.088

    const-wide v80, 0x3fa6872b020c49baL    # 0.044

    const-wide v86, 0x3fb6872b020c49baL    # 0.088

    const-wide v89, 0x3fe9db22d0e56042L    # 0.808

    invoke-direct/range {v73 .. v90}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x5

    const/4 v4, 0x6

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ls9/a;

    move-object v5, v2

    const-wide v6, 0x3fc47ae147ae147bL    # 0.16

    const-wide v8, 0x3fe04189374bc6a8L    # 0.508

    const-wide v10, 0x3fbf3b645a1cac08L    # 0.122

    const-wide v12, 0x3faa9fbe76c8b439L    # 0.052

    const-wide v18, 0x3fbf3b645a1cac08L    # 0.122

    const/high16 v20, 0x41380000    # 11.5f

    const-wide v21, 0x3fee978d4fdf3b64L    # 0.956

    invoke-direct/range {v5 .. v22}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x5

    const/4 v4, 0x7

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ls9/a;

    move-object v5, v2

    const-wide v6, 0x3fc147ae147ae148L    # 0.135

    const-wide v8, 0x3fe353f7ced91687L    # 0.604

    const-wide v10, 0x3fc28f5c28f5c28fL    # 0.145

    const-wide v12, 0x3fafbe76c8b43958L    # 0.062

    const-wide/16 v71, 0x0

    const-wide v18, 0x3fc28f5c28f5c28fL    # 0.145

    const/high16 v57, 0x41380000    # 11.5f

    const-wide v21, 0x3ff228f5c28f5c29L    # 1.135

    invoke-direct/range {v5 .. v22}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x5

    const/16 v4, 0x8

    invoke-static {v2, v4}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ls9/a;

    move-object/from16 v42, v2

    const-wide v43, 0x3fbd70a3d70a3d71L    # 0.115

    const-wide v45, 0x3fe6147ae147ae14L    # 0.69

    const-wide v47, 0x3fc53f7ced916873L    # 0.166

    const-wide v49, 0x3fb22d0e56041893L    # 0.071

    const-wide v55, 0x3fc53f7ced916873L    # 0.166

    const-wide v58, 0x3ff4cccccccccccdL    # 1.3

    const-wide/16 v51, 0x0

    invoke-direct/range {v42 .. v59}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v4, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x5

    invoke-static {v2, v3}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ls9/a;

    move-object/from16 v60, v3

    const-wide v61, 0x3fb78d4fdf3b645aL    # 0.092

    const-wide v63, 0x3fe92f1a9fbe76c9L    # 0.787

    const-wide v65, 0x3fd072b020c49ba6L    # 0.257

    const-wide v67, 0x3fb70a3d70a3d70aL    # 0.09

    const-wide/16 v69, 0x0

    const-wide v73, 0x3fd072b020c49ba6L    # 0.257

    const/high16 v75, 0x41380000    # 11.5f

    const-wide v76, 0x3ffaa7ef9db22d0eL    # 1.666

    invoke-direct/range {v60 .. v77}, Ls9/a;-><init>(DDDDDDDFD)V

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v1, v0, Ls9/b;->e:Ljava/util/HashMap;

    new-instance v1, Ls9/a;

    move-object v4, v1

    const-wide v5, 0x3fceb851eb851eb8L    # 0.24

    const-wide v7, 0x3fe68f5c28f5c28fL    # 0.705

    const-wide v9, 0x3fc5c28f5c28f5c3L    # 0.17

    const-wide v11, 0x3fb5c28f5c28f5c3L    # 0.085

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const-wide v17, 0x3fc5c28f5c28f5c3L    # 0.17

    const/high16 v19, 0x41400000    # 12.0f

    const-wide v20, 0x3ff570a3d70a3d71L    # 1.34

    invoke-direct/range {v4 .. v21}, Ls9/a;-><init>(DDDDDDDFD)V

    iput-object v1, v0, Ls9/b;->i:Ls9/a;

    iput-object v1, v0, Ls9/b;->j:Ls9/a;

    return-void
.end method

.method public static e(II)Ljava/lang/String;
    .locals 1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ","

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Landroid/widget/ImageView;)V
    .locals 8

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Ls9/b;->d()I

    move-result v1

    int-to-double v1, v1

    iget-object v3, p0, Ls9/b;->j:Ls9/a;

    iget-wide v3, v3, Ls9/a;->b:D

    mul-double/2addr v1, v3

    double-to-int v1, v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Ls9/b;->d()I

    move-result v1

    int-to-double v1, v1

    iget-object v3, p0, Ls9/b;->j:Ls9/a;

    iget-wide v3, v3, Ls9/a;->b:D

    mul-double/2addr v1, v3

    double-to-int v1, v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    new-instance v0, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Ls9/b;->d()I

    move-result v1

    int-to-double v1, v1

    iget-object v3, p0, Ls9/b;->j:Ls9/a;

    iget-wide v3, v3, Ls9/a;->e:D

    mul-double/2addr v1, v3

    double-to-int v1, v1

    invoke-virtual {p0}, Ls9/b;->d()I

    move-result v2

    int-to-double v2, v2

    iget-object v4, p0, Ls9/b;->j:Ls9/a;

    iget-wide v4, v4, Ls9/a;->c:D

    mul-double/2addr v2, v4

    double-to-int v2, v2

    invoke-virtual {p0}, Ls9/b;->d()I

    move-result v3

    int-to-double v3, v3

    iget-object v5, p0, Ls9/b;->j:Ls9/a;

    iget-wide v5, v5, Ls9/a;->f:D

    mul-double/2addr v3, v5

    double-to-int v3, v3

    invoke-virtual {p0}, Ls9/b;->d()I

    move-result v4

    int-to-double v4, v4

    iget-object p0, p0, Ls9/b;->j:Ls9/a;

    iget-wide v6, p0, Ls9/a;->d:D

    mul-double/2addr v4, v6

    double-to-int p0, v4

    invoke-virtual {v0, v1, v2, v3, p0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    invoke-virtual {p1, p0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final b(Landroid/content/Context;Lcom/honeyspace/search/ui/honeypot/presentation/content/AppLabelTextView;)V
    .locals 4

    invoke-virtual {p0}, Ls9/b;->d()I

    move-result v0

    int-to-double v0, v0

    iget-object v2, p0, Ls9/b;->j:Ls9/a;

    iget-wide v2, v2, Ls9/a;->g:D

    mul-double/2addr v0, v2

    double-to-int v0, v0

    const/4 v1, 0x0

    invoke-virtual {p2, v1, v1, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p2}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    float-to-int v0, v0

    iget-boolean v2, p0, Ls9/b;->k:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Ls9/b;->j:Ls9/a;

    iget p0, p0, Ls9/a;->h:F

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p0, v0

    float-to-int v0, p0

    :goto_0
    int-to-float p0, v0

    sget-object v0, Lcom/honeyspace/ui/common/FontScaleMapper;->INSTANCE:Lcom/honeyspace/ui/common/FontScaleMapper;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/FontScaleMapper;->getScaleValue(Landroid/content/Context;)F

    move-result p1

    mul-float/2addr p1, p0

    invoke-virtual {p2, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method

.method public final c(Landroid/widget/LinearLayout;)V
    .locals 4

    invoke-virtual {p0}, Ls9/b;->d()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getAppTrayWidth "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Ls9/b;->d()I

    move-result v0

    int-to-double v0, v0

    iget-object v2, p0, Ls9/b;->j:Ls9/a;

    iget-wide v2, v2, Ls9/a;->i:D

    mul-double/2addr v0, v2

    double-to-int v0, v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getAppTrayHeight "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Ls9/b;->d()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ls9/b;->d()I

    move-result v0

    int-to-double v0, v0

    iget-object v2, p0, Ls9/b;->j:Ls9/a;

    iget-wide v2, v2, Ls9/a;->i:D

    mul-double/2addr v0, v2

    double-to-int v0, v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ls9/b;->d()I

    move-result v0

    int-to-double v0, v0

    iget-object v2, p0, Ls9/b;->j:Ls9/a;

    iget-wide v2, v2, Ls9/a;->i:D

    mul-double/2addr v0, v2

    double-to-int v0, v0

    invoke-virtual {p1, v0}, Landroid/view/View;->setMinimumHeight(I)V

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {p0}, Ls9/b;->d()I

    move-result p0

    iput p0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    :cond_1
    :goto_0
    return-void
.end method

.method public final d()I
    .locals 4

    iget v0, p0, Ls9/b;->h:I

    int-to-double v0, v0

    iget-object p0, p0, Ls9/b;->j:Ls9/a;

    iget-wide v2, p0, Ls9/a;->a:D

    mul-double/2addr v0, v2

    double-to-int p0, v0

    return p0
.end method

.method public final f(Z)V
    .locals 0

    iput-boolean p1, p0, Ls9/b;->k:Z

    return-void
.end method

.method public final g(ILandroid/content/res/Resources;)V
    .locals 7

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    const-string v1, "resources.configuration"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v2, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v2, v3, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    iget-boolean v5, p0, Ls9/b;->k:Z

    const/4 v6, 0x2

    if-eqz v5, :cond_1

    goto :goto_2

    :cond_1
    sget-object v4, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v5

    if-eqz v5, :cond_3

    if-eqz v2, :cond_2

    move v4, v6

    goto :goto_2

    :cond_2
    const/4 v0, 0x3

    :goto_1
    move v4, v0

    goto :goto_2

    :cond_3
    invoke-virtual {v4}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v4

    if-eqz v4, :cond_5

    iget v0, v0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    if-nez v0, :cond_5

    if-eqz v2, :cond_4

    const/4 v0, 0x4

    goto :goto_1

    :cond_4
    const/4 v0, 0x5

    goto :goto_1

    :cond_5
    xor-int/lit8 v4, v2, 0x1

    :goto_2
    invoke-static {v4, p1}, Ls9/b;->e(II)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "updateConfiguration "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Ls9/b;->e:Ljava/util/HashMap;

    iget-object v2, p0, Ls9/b;->i:Ls9/a;

    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "ratioMap.getOrDefault(key, defaultRatio)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ls9/a;

    iput-object p1, p0, Ls9/b;->j:Ls9/a;

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Ls9/b;->k:Z

    if-eqz v0, :cond_6

    const v0, 0x7f07018d

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v0

    goto :goto_3

    :cond_6
    iget v0, p1, Landroid/content/res/Configuration;->screenWidthDp:I

    :goto_3
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    const v2, 0x7f070220

    invoke-virtual {p2, v2, v1, v3}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    invoke-virtual {v1}, Landroid/util/TypedValue;->getFloat()F

    move-result v1

    int-to-float v2, v6

    mul-float/2addr v1, v2

    int-to-float v2, v3

    sub-float/2addr v2, v1

    float-to-int v1, v2

    mul-int/2addr v0, v1

    iget-boolean v1, p0, Ls9/b;->k:Z

    if-eqz v1, :cond_7

    goto :goto_4

    :cond_7
    iget p1, p1, Landroid/content/res/Configuration;->densityDpi:I

    mul-int/2addr v0, p1

    div-int/lit16 v0, v0, 0xa0

    :goto_4
    const p1, 0x7f0706c1

    if-eqz v1, :cond_8

    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    goto :goto_5

    :cond_8
    sget-object v1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v2

    const v4, 0x7f0902b5

    if-eqz v2, :cond_a

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    if-ne p1, v3, :cond_9

    invoke-virtual {p2, v4, v0, v3}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p1

    goto :goto_5

    :cond_9
    const p1, 0x7f0706c5

    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    float-to-int p1, p1

    sub-int p1, v0, p1

    div-int/2addr p1, v6

    goto :goto_6

    :cond_a
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-virtual {p2, v4, v0, v3}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p1

    goto :goto_5

    :cond_b
    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    if-ne v1, v6, :cond_c

    invoke-virtual {p2, v4, v0, v3}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p1

    goto :goto_5

    :cond_c
    invoke-virtual {p2, p1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    :goto_5
    float-to-int p1, p1

    :goto_6
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "deviceWidthPx : "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " parentMarginPx : "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    mul-int/2addr p1, v6

    sub-int/2addr v0, p1

    iput v0, p0, Ls9/b;->h:I

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "AppIconStyleManager"

    return-object p0
.end method
