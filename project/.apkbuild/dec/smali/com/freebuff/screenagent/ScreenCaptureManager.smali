.class public Lcom/freebuff/screenagent/ScreenCaptureManager;
.super Ljava/lang/Object;
.source "ScreenCaptureManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/freebuff/screenagent/ScreenCaptureManager$Listener;,
        Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ScreenCapture"


# instance fields
.field private final context:Landroid/content/Context;

.field private densityDpi:I

.field private final frameLock:Ljava/lang/Object;

.field private handler:Landroid/os/Handler;

.field private handlerThread:Landroid/os/HandlerThread;

.field private height:I

.field private imageReader:Landroid/media/ImageReader;

.field private latestFrame:Landroid/graphics/Bitmap;

.field private latestFrameAt:J

.field private listener:Lcom/freebuff/screenagent/ScreenCaptureManager$Listener;

.field private projection:Landroid/media/projection/MediaProjection;

.field private final projectionCallback:Landroid/media/projection/MediaProjection$Callback;

.field private projectionManager:Landroid/media/projection/MediaProjectionManager;

.field private volatile ready:Z

.field private final released:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final stopNotified:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private virtualDisplay:Landroid/hardware/display/VirtualDisplay;

.field private width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->frameLock:Ljava/lang/Object;

    .line 42
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->released:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 43
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->stopNotified:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 56
    iput-boolean v1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->ready:Z

    .line 59
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrameAt:J

    .line 61
    new-instance v0, Lcom/freebuff/screenagent/ScreenCaptureManager$1;

    invoke-direct {v0, p0}, Lcom/freebuff/screenagent/ScreenCaptureManager$1;-><init>(Lcom/freebuff/screenagent/ScreenCaptureManager;)V

    iput-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projectionCallback:Landroid/media/projection/MediaProjection$Callback;

    .line 72
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->context:Landroid/content/Context;

    .line 73
    return-void
.end method

.method static synthetic access$000(Lcom/freebuff/screenagent/ScreenCaptureManager;Z)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/ScreenCaptureManager;->releaseInternal(Z)V

    return-void
.end method

.method static synthetic access$100(Lcom/freebuff/screenagent/ScreenCaptureManager;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->stopNotified:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$200(Lcom/freebuff/screenagent/ScreenCaptureManager;)Lcom/freebuff/screenagent/ScreenCaptureManager$Listener;
    .locals 0

    .line 33
    iget-object p0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->listener:Lcom/freebuff/screenagent/ScreenCaptureManager$Listener;

    return-object p0
.end method

.method private static clampRect(Landroid/graphics/Rect;II)Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;
    .locals 4

    .line 278
    iget v0, p0, Landroid/graphics/Rect;->left:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 279
    iget v2, p0, Landroid/graphics/Rect;->top:I

    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 280
    iget v3, p0, Landroid/graphics/Rect;->right:I

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 281
    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    invoke-static {p0, p2}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 282
    if-le p1, v0, :cond_1

    if-gt p0, v2, :cond_0

    goto :goto_0

    .line 283
    :cond_0
    new-instance p2, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;

    int-to-float v0, v0

    int-to-float v1, v2

    int-to-float p1, p1

    int-to-float p0, p0

    invoke-direct {p2, v0, v1, p1, p0}, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;-><init>(FFFF)V

    return-object p2

    .line 282
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private createVirtualDisplay()V
    .locals 12

    .line 106
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projection:Landroid/media/projection/MediaProjection;

    if-nez v0, :cond_0

    return-void

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->imageReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_1

    .line 109
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->imageReader:Landroid/media/ImageReader;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 110
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->imageReader:Landroid/media/ImageReader;

    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    goto :goto_0

    .line 111
    :catchall_0
    move-exception v0

    .line 115
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_2

    .line 117
    :try_start_1
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 120
    goto :goto_1

    .line 118
    :catchall_1
    move-exception v0

    .line 122
    :cond_2
    :goto_1
    iget v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->width:I

    iget v1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->height:I

    const/4 v2, 0x1

    const/4 v3, 0x3

    invoke-static {v0, v1, v2, v3}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v0

    iput-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->imageReader:Landroid/media/ImageReader;

    .line 123
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->imageReader:Landroid/media/ImageReader;

    new-instance v1, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda0;-><init>(Lcom/freebuff/screenagent/ScreenCaptureManager;)V

    iget-object v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1, v2}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 151
    iget-object v3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projection:Landroid/media/projection/MediaProjection;

    iget v5, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->width:I

    iget v6, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->height:I

    iget v7, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->densityDpi:I

    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->imageReader:Landroid/media/ImageReader;

    .line 157
    invoke-virtual {v0}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v9

    iget-object v11, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handler:Landroid/os/Handler;

    .line 151
    const-string v4, "screen-agent-capture"

    const/16 v8, 0x10

    const/4 v10, 0x0

    invoke-virtual/range {v3 .. v11}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 160
    return-void
.end method

.method private imageToBitmap(Landroid/media/Image;)Landroid/graphics/Bitmap;
    .locals 5

    .line 163
    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object p1

    .line 164
    if-eqz p1, :cond_2

    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_0

    .line 165
    :cond_0
    const/4 v0, 0x0

    aget-object p1, p1, v0

    .line 166
    invoke-virtual {p1}, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 167
    invoke-virtual {p1}, Landroid/media/Image$Plane;->getPixelStride()I

    move-result v2

    .line 168
    invoke-virtual {p1}, Landroid/media/Image$Plane;->getRowStride()I

    move-result p1

    .line 169
    iget v3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->width:I

    mul-int/2addr v3, v2

    sub-int/2addr p1, v3

    .line 170
    iget v3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->width:I

    const/4 v4, 0x1

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    div-int/2addr p1, v2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/2addr v3, p1

    .line 172
    iget p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->height:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, p1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 173
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    move-result-object v2

    check-cast v2, Ljava/nio/ByteBuffer;

    .line 174
    invoke-virtual {p1, v1}, Landroid/graphics/Bitmap;->copyPixelsFromBuffer(Ljava/nio/Buffer;)V

    .line 175
    iget v1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->width:I

    if-ne v3, v1, :cond_1

    return-object p1

    .line 177
    :cond_1
    iget v1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->width:I

    iget v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->height:I

    invoke-static {p1, v0, v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 178
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 179
    return-object v0

    .line 164
    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private maybeResizeToScreen()V
    .locals 5

    .line 183
    invoke-virtual {p0}, Lcom/freebuff/screenagent/ScreenCaptureManager;->isReady()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 184
    :cond_0
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object v0

    .line 185
    const/4 v1, 0x0

    aget v2, v0, v1

    iget v3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->width:I

    const/4 v4, 0x1

    if-ne v2, v3, :cond_1

    aget v2, v0, v4

    iget v3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->height:I

    if-ne v2, v3, :cond_1

    return-void

    .line 186
    :cond_1
    aget v1, v0, v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 187
    aget v0, v0, v4

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 188
    new-instance v2, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v2, v4}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 189
    iget-object v3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handler:Landroid/os/Handler;

    if-nez v3, :cond_2

    return-void

    .line 190
    :cond_2
    iget-object v3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handler:Landroid/os/Handler;

    new-instance v4, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, v1, v0, v2}, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda2;-><init>(Lcom/freebuff/screenagent/ScreenCaptureManager;IILjava/util/concurrent/CountDownLatch;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    .line 206
    if-eqz v0, :cond_3

    .line 208
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x2

    invoke-virtual {v2, v3, v4, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 211
    goto :goto_0

    .line 209
    :catch_0
    move-exception v0

    .line 210
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 213
    :cond_3
    :goto_0
    return-void
.end method

.method private releaseInternal(Z)V
    .locals 9

    .line 292
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->released:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 293
    :cond_0
    iput-boolean v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->ready:Z

    .line 294
    iget-object v7, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projection:Landroid/media/projection/MediaProjection;

    .line 295
    iget-object v6, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->imageReader:Landroid/media/ImageReader;

    .line 296
    iget-object v5, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 297
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projection:Landroid/media/projection/MediaProjection;

    .line 298
    iput-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->imageReader:Landroid/media/ImageReader;

    .line 299
    iput-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    .line 301
    new-instance v0, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;

    move-object v3, v0

    move-object v4, p0

    move v8, p1

    invoke-direct/range {v3 .. v8}, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda1;-><init>(Lcom/freebuff/screenagent/ScreenCaptureManager;Landroid/hardware/display/VirtualDisplay;Landroid/media/ImageReader;Landroid/media/projection/MediaProjection;Z)V

    .line 337
    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handler:Landroid/os/Handler;

    if-nez p1, :cond_1

    goto :goto_0

    .line 341
    :cond_1
    :try_start_0
    iget-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 344
    goto :goto_1

    .line 342
    :catchall_0
    move-exception p1

    .line 343
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    .line 338
    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 346
    :goto_1
    iget-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handlerThread:Landroid/os/HandlerThread;

    if-eqz p1, :cond_3

    .line 348
    :try_start_1
    iget-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->quitSafely()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 351
    goto :goto_2

    .line 349
    :catchall_1
    move-exception p1

    .line 353
    :cond_3
    :goto_2
    return-void
.end method


# virtual methods
.method public captureRedacted(Ljava/util/List;)Landroid/graphics/Bitmap;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)",
            "Landroid/graphics/Bitmap;"
        }
    .end annotation

    .line 221
    invoke-virtual {p0}, Lcom/freebuff/screenagent/ScreenCaptureManager;->isReady()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 222
    :cond_0
    invoke-direct {p0}, Lcom/freebuff/screenagent/ScreenCaptureManager;->maybeResizeToScreen()V

    .line 224
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    const-wide/16 v4, 0x708

    add-long/2addr v2, v4

    .line 225
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-gez v0, :cond_3

    .line 226
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->frameLock:Ljava/lang/Object;

    monitor-enter v0

    .line 227
    :try_start_0
    iget-object v4, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_2

    monitor-exit v0

    goto :goto_0

    .line 228
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 229
    const-wide/16 v4, 0x1e

    invoke-static {v4, v5}, Lcom/freebuff/screenagent/Ui;->sleepQuietly(J)V

    .line 230
    invoke-virtual {p0}, Lcom/freebuff/screenagent/ScreenCaptureManager;->isReady()Z

    move-result v0

    if-nez v0, :cond_1

    return-object v1

    .line 228
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 234
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->frameLock:Ljava/lang/Object;

    monitor-enter v0

    .line 235
    :try_start_2
    iget-object v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_a

    iget-object v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v2, :cond_4

    goto/16 :goto_2

    .line 237
    :cond_4
    :try_start_3
    iget-object v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 241
    nop

    .line 242
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 243
    if-nez v2, :cond_5

    return-object v1

    .line 245
    :cond_5
    if-eqz p1, :cond_9

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    .line 246
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 247
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 248
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 249
    const/high16 v3, -0x1000000

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 250
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 251
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 252
    iget-object v4, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->context:Landroid/content/Context;

    const v5, 0x3f99999a    # 1.2f

    invoke-static {v4, v5}, Lcom/freebuff/screenagent/Ui;->dp(Landroid/content/Context;F)F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 253
    const v4, -0xbbb39a

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 254
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Rect;

    .line 255
    if-eqz v4, :cond_6

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v5

    if-lez v5, :cond_6

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v5

    if-gtz v5, :cond_7

    goto :goto_1

    .line 256
    :cond_7
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    invoke-static {v4, v5, v6}, Lcom/freebuff/screenagent/ScreenCaptureManager;->clampRect(Landroid/graphics/Rect;II)Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;

    move-result-object v4

    .line 257
    if-nez v4, :cond_8

    goto :goto_1

    .line 258
    :cond_8
    iget v6, v4, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;->left:F

    iget v7, v4, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;->top:F

    iget v8, v4, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;->right:F

    iget v9, v4, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;->bottom:F

    move-object v5, v0

    move-object v10, v1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 259
    iget v6, v4, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;->left:F

    iget v7, v4, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;->top:F

    iget v8, v4, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;->right:F

    iget v9, v4, Lcom/freebuff/screenagent/ScreenCaptureManager$RectFCompat;->bottom:F

    move-object v10, v3

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 260
    goto :goto_1

    .line 262
    :cond_9
    return-object v2

    .line 238
    :catchall_1
    move-exception p1

    .line 239
    :try_start_5
    const-string v2, "ScreenCapture"

    const-string v3, "Frame copy failed"

    invoke-static {v2, v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 240
    monitor-exit v0

    return-object v1

    .line 235
    :cond_a
    :goto_2
    monitor-exit v0

    return-object v1

    .line 242
    :catchall_2
    move-exception p1

    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p1
.end method

.method public isReady()Z
    .locals 1

    .line 76
    iget-boolean v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->ready:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->released:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projection:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->imageReader:Landroid/media/ImageReader;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method synthetic lambda$createVirtualDisplay$0$com-freebuff-screenagent-ScreenCaptureManager(Landroid/media/ImageReader;)V
    .locals 4

    .line 124
    nop

    .line 126
    :try_start_0
    invoke-virtual {p1}, Landroid/media/ImageReader;->acquireLatestImage()Landroid/media/Image;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 127
    if-nez p1, :cond_1

    .line 142
    if-eqz p1, :cond_0

    .line 144
    :try_start_1
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 147
    goto :goto_0

    .line 145
    :catchall_0
    move-exception p1

    .line 127
    :cond_0
    :goto_0
    return-void

    .line 128
    :cond_1
    :try_start_2
    invoke-direct {p0, p1}, Lcom/freebuff/screenagent/ScreenCaptureManager;->imageToBitmap(Landroid/media/Image;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 129
    if-nez v0, :cond_3

    .line 142
    if-eqz p1, :cond_2

    .line 144
    :try_start_3
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 147
    goto :goto_1

    .line 145
    :catchall_1
    move-exception p1

    .line 129
    :cond_2
    :goto_1
    return-void

    .line 130
    :cond_3
    :try_start_4
    iget-object v1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->frameLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 131
    :try_start_5
    iget-object v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->released:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 132
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 133
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 142
    if-eqz p1, :cond_4

    .line 144
    :try_start_6
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 147
    goto :goto_2

    .line 145
    :catchall_2
    move-exception p1

    .line 133
    :cond_4
    :goto_2
    return-void

    .line 135
    :cond_5
    :try_start_7
    iget-object v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 136
    :cond_6
    iput-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    .line 137
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrameAt:J

    .line 138
    monitor-exit v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 142
    if-eqz p1, :cond_7

    .line 144
    :try_start_8
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_4

    .line 138
    :catchall_3
    move-exception v0

    :try_start_9
    monitor-exit v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :try_start_a
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 139
    :catchall_4
    move-exception v0

    goto :goto_3

    :catchall_5
    move-exception v0

    const/4 p1, 0x0

    .line 140
    :goto_3
    :try_start_b
    const-string v1, "ScreenCapture"

    const-string v2, "Frame read failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .line 142
    if-eqz p1, :cond_7

    .line 144
    :try_start_c
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 147
    :goto_4
    goto :goto_5

    .line 145
    :catchall_6
    move-exception p1

    goto :goto_4

    .line 150
    :cond_7
    :goto_5
    return-void

    .line 142
    :catchall_7
    move-exception v0

    if-eqz p1, :cond_8

    .line 144
    :try_start_d
    invoke-virtual {p1}, Landroid/media/Image;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 147
    goto :goto_6

    .line 145
    :catchall_8
    move-exception p1

    .line 149
    :cond_8
    :goto_6
    throw v0
.end method

.method synthetic lambda$maybeResizeToScreen$1$com-freebuff-screenagent-ScreenCaptureManager(IILjava/util/concurrent/CountDownLatch;)V
    .locals 12

    .line 192
    :try_start_0
    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->released:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projection:Landroid/media/projection/MediaProjection;

    if-nez v0, :cond_0

    goto :goto_0

    .line 193
    :cond_0
    iput p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->width:I

    .line 194
    iput p2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->height:I

    .line 195
    iget-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->frameLock:Ljava/lang/Object;

    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 196
    :try_start_1
    iget-object p2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 197
    :cond_1
    const/4 p2, 0x0

    iput-object p2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    .line 198
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 199
    :try_start_2
    iget-object v1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->imageReader:Landroid/media/ImageReader;

    iget-object v2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    if-nez v2, :resize_done

    iget v3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->width:I

    iget v4, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->height:I

    const/4 v5, 0x1

    const/4 v6, 0x3

    invoke-static {v3, v4, v5, v6}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v3

    new-instance v4, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lcom/freebuff/screenagent/ScreenCaptureManager$$ExternalSyntheticLambda0;-><init>(Lcom/freebuff/screenagent/ScreenCaptureManager;)V

    iget-object v5, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handler:Landroid/os/Handler;

    invoke-virtual {v3, v4, v5}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    iget v4, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->width:I

    iget v5, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->height:I

    iget v6, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->densityDpi:I

    invoke-virtual {v2, v4, v5, v6}, Landroid/hardware/display/VirtualDisplay;->resize(III)V

    invoke-virtual {v3}, Landroid/media/ImageReader;->getSurface()Landroid/view/Surface;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/hardware/display/VirtualDisplay;->setSurface(Landroid/view/Surface;)V

    iput-object v3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->imageReader:Landroid/media/ImageReader;

    if-eqz v1, :resize_done

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    invoke-virtual {v1}, Landroid/media/ImageReader;->close()V

    :resize_done
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 198
    :catchall_0
    move-exception p2

    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 203
    :cond_2
    :goto_0
    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 192
    return-void

    .line 200
    :catchall_1
    move-exception p1

    .line 201
    :try_start_5
    const-string p2, "ScreenCapture"

    const-string v0, "Could not resize capture"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 203
    :goto_1
    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 204
    nop

    .line 205
    return-void

    .line 203
    :catchall_2
    move-exception p1

    invoke-virtual {p3}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 204
    throw p1
.end method

.method synthetic lambda$releaseInternal$2$com-freebuff-screenagent-ScreenCaptureManager(Landroid/hardware/display/VirtualDisplay;Landroid/media/ImageReader;Landroid/media/projection/MediaProjection;Z)V
    .locals 0

    .line 302
    if-eqz p1, :cond_0

    .line 304
    :try_start_0
    invoke-virtual {p1}, Landroid/hardware/display/VirtualDisplay;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 307
    goto :goto_0

    .line 305
    :catchall_0
    move-exception p1

    .line 309
    :cond_0
    :goto_0
    const/4 p1, 0x0

    if-eqz p2, :cond_1

    .line 311
    :try_start_1
    invoke-virtual {p2, p1, p1}, Landroid/media/ImageReader;->setOnImageAvailableListener(Landroid/media/ImageReader$OnImageAvailableListener;Landroid/os/Handler;)V

    .line 312
    invoke-virtual {p2}, Landroid/media/ImageReader;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 315
    goto :goto_1

    .line 313
    :catchall_1
    move-exception p2

    .line 317
    :cond_1
    :goto_1
    if-eqz p3, :cond_2

    if-nez p4, :cond_2

    .line 319
    :try_start_2
    iget-object p2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projectionCallback:Landroid/media/projection/MediaProjection$Callback;

    invoke-virtual {p3, p2}, Landroid/media/projection/MediaProjection;->unregisterCallback(Landroid/media/projection/MediaProjection$Callback;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 322
    goto :goto_2

    .line 320
    :catchall_2
    move-exception p2

    .line 324
    :cond_2
    :goto_2
    if-eqz p3, :cond_3

    if-nez p4, :cond_3

    .line 326
    :try_start_3
    invoke-virtual {p3}, Landroid/media/projection/MediaProjection;->stop()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 329
    goto :goto_3

    .line 327
    :catchall_3
    move-exception p2

    .line 331
    :cond_3
    :goto_3
    iget-object p2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->frameLock:Ljava/lang/Object;

    monitor-enter p2

    .line 332
    :try_start_4
    iget-object p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    if-eqz p3, :cond_4

    iget-object p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result p3

    if-nez p3, :cond_4

    iget-object p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->recycle()V

    .line 333
    :cond_4
    iput-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->latestFrame:Landroid/graphics/Bitmap;

    .line 334
    monitor-exit p2

    .line 335
    return-void

    .line 334
    :catchall_4
    move-exception p1

    monitor-exit p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    throw p1
.end method

.method public release()V
    .locals 1

    .line 288
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/freebuff/screenagent/ScreenCaptureManager;->releaseInternal(Z)V

    .line 289
    return-void
.end method

.method public start(ILandroid/content/Intent;Lcom/freebuff/screenagent/ScreenCaptureManager$Listener;)V
    .locals 1

    .line 84
    iput-object p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->listener:Lcom/freebuff/screenagent/ScreenCaptureManager$Listener;

    .line 85
    new-instance p3, Landroid/os/HandlerThread;

    const-string v0, "screen-agent-capture"

    invoke-direct {p3, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handlerThread:Landroid/os/HandlerThread;

    .line 86
    iget-object p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {p3}, Landroid/os/HandlerThread;->start()V

    .line 87
    new-instance p3, Landroid/os/Handler;

    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handler:Landroid/os/Handler;

    .line 89
    iget-object p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->context:Landroid/content/Context;

    const-string v0, "media_projection"

    invoke-virtual {p3, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/media/projection/MediaProjectionManager;

    iput-object p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projectionManager:Landroid/media/projection/MediaProjectionManager;

    .line 90
    iget-object p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projectionManager:Landroid/media/projection/MediaProjectionManager;

    if-eqz p3, :cond_1

    .line 91
    iget-object p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projectionManager:Landroid/media/projection/MediaProjectionManager;

    invoke-virtual {p3, p1, p2}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object p1

    iput-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projection:Landroid/media/projection/MediaProjection;

    .line 92
    iget-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projection:Landroid/media/projection/MediaProjection;

    if-eqz p1, :cond_0

    .line 94
    iget-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->context:Landroid/content/Context;

    invoke-static {p1}, Lcom/freebuff/screenagent/Ui;->screenSize(Landroid/content/Context;)[I

    move-result-object p1

    .line 95
    const/4 p2, 0x0

    aget p2, p1, p2

    const/4 p3, 0x1

    invoke-static {p3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->width:I

    .line 96
    aget p1, p1, p3

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->height:I

    .line 97
    iget-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->context:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->densityDpi:I

    iput p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->densityDpi:I

    .line 100
    iget-object p1, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projection:Landroid/media/projection/MediaProjection;

    iget-object p2, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->projectionCallback:Landroid/media/projection/MediaProjection$Callback;

    iget-object v0, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->handler:Landroid/os/Handler;

    invoke-virtual {p1, p2, v0}, Landroid/media/projection/MediaProjection;->registerCallback(Landroid/media/projection/MediaProjection$Callback;Landroid/os/Handler;)V

    .line 101
    invoke-direct {p0}, Lcom/freebuff/screenagent/ScreenCaptureManager;->createVirtualDisplay()V

    .line 102
    iput-boolean p3, p0, Lcom/freebuff/screenagent/ScreenCaptureManager;->ready:Z

    .line 103
    return-void

    .line 92
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Screen capture permission was not granted."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 90
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "MediaProjectionManager is not available."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
