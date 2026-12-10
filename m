Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921522;
	b=mgPGvjk19Nm74Fc9VKz8+Po7GHM11PJajrppHCC0QcZgEOpuojhGWUBFhDPe10uSTNsG
	 hiQTXLtSdhjlOTyT85Bo6EEUni5woH+kjNeKegsW+cgs+UqzeTIcXX31rRqfWAPMTFAkA
	 9lkIHQ5eHNd07V0U+JZpVtUQFXMU3eMgnEuFx84OolU2lByEOFIW+RS1und9s8KNCfXe3
	 xGp/8SpCBbgasl+qF8bxWPkal4y+FZJYv1/gYJDm298ll5MkyIMV+7hzfM6Y8DEwFskrE
	 j5sgxcbn4bFYpn2tLDR56p0U2CJA+WuJ4PD4zXcmb+PFG0xyaJlAfPExElCGZVs0qRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sT1ICoFL1U6pVlOEquygYffyK3+Gy1ITTNpSLIkjLss=;
	b=0MB7xgGAAjSmUlYJBzlHHr5h9EhWUK2ppW7U0zLohw/97pHaSB0sQbkXL7xo+XD+oCzc
	 cTUKrmHkSLC5aVcaxIRwFILSM/BpkDtSym75lvHt0VyYM30VqsKxPnr15sBdNx1i1ZQxi
	 WiaJpunnZUik7SLusB4lYqY2uwvebkRbX2emB8uYAyUB32XGF9yijRfXlgg1E51WN2GIE
	 RJRWTcX7i+Z0XzUpB8rrV2uVGwAE2eoK/2Sie4C5g87z7bBEvdG+N6zMwCd3E/is8MC1C
	 OZqbeNAfIz1DrxOx5dm9v/NZdqpTl4Rj5pNsoKYH2BhmvFT4NeYbusmWmTNTyCzFNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dxk42jrR;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1DB606A32D
	for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 16:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD1DB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dxk42jrR
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1984918f8f.1
        for <dmaengine@vger.kernel.org>; Thu, 10 Dec 2026 08:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796921520; x=1797526320; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sT1ICoFL1U6pVlOEquygYffyK3+Gy1ITTNpSLIkjLss=;
        b=dxk42jrRdyAM0cqZWba6Ws0Nh2cqLRFJd4UOMs8B//HhODtj7P92KbtXJ0ep05bIUt
         oxmjeRluK6sopM7dyIkphsdvZRpMdxR1OJk3JdckbOOSqzq/gdewVnE2NVlg0RXPdzcW
         aWL4RA15P2hrFUWqs/07LhYRmdiDIPz0iu1M0QSVEcfVQmuuC2i+3Q7FX3RtFY/5OP3I
         LJOQr+hQOxBaHVOc4JoCxCJJO/Mkt+5I/l1QWLRq828oJUh/DHk4a+5YaIVroP5TIXJ7
         VEbiSjArUS9726X3TLzM3LEKGOY/91pKc70P2F3tBuSlZHKEbK3JfhF/9E7b4dJqEifl
         /FCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921520; x=1797526320;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sT1ICoFL1U6pVlOEquygYffyK3+Gy1ITTNpSLIkjLss=;
        b=Dz5q9ZcYJ/RWTCYubRFoWLWwABZDuF+VuoOLoeWCceJEX+U9vIF5c5MC64agDQwC0R
         nC8K6bmhL5JCKxlHag1Wk5R0fgtimxQEhiz3uEB2jbwLddM+xR3sBoR5qIh3WLJWzwU/
         x1fCptEoKe5bxW6S8DAOtCUqNG18SPR1LZ+EX+2wdUUInGA5OxcEd/QLeT4RCVP9iUpJ
         TttHIsjcVLycdbiPpTtMq90GDj9o4vrIFGivhhoY0Spn3ObpdN9Jrk4jBvSsx0jczAA0
         LuSve4fjpnIxhA+kTrzwwKjoU9dNJ1CQUKUl7NLapoleHfxzgSDQp4lx5bCZRBQJdzA5
         9DaQ==
X-Forwarded-Encrypted: i=1; AL+hErHiXvT+IjpF2M0Qoqo6IOnPYRe3k3HYXhv+vEwZ7DABVImkVb7ZKvOu+MtEEmnpaj94rklZQKku/u4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqkeuzpHA7foh6UaOBokBj074HET8V6CBAM4/JZmIkPZIl6q75
	5S15nOEePPbbKhhRK/nYNC2gh9fqyjWCoqoOG3O1c5hM1s5BwRsqpccRIIirMHndupU=
X-Gm-Gg: AZFdTZfQqkTRPZ1lPuxzvMQaA+690V2mkAd7QGjXKLi15tLZNEW0H40l6G/BDUNhBnY
	ijqWIE7MPYMZSTxRYjLRQsFscvHG4DDxMlYN0uySDE1HTjqPFeh49Fq+m9mj+MWvBHguDO1oJwY
	cuMFOiU2fZXWCc4yWbGlzR+uIN5PnFB/Nr78xxNKwayTdAG++xQmAbvZYIO81/MgqQQ51YQRUs1
	ZnNJVVPZT+mJO3Jm9x9al5LC3KuWFFM1nsSaDFzlk+a9HPepOfpreM8eAaFYDPasF6eC3ZN+fb4
	GTSVJwBya0poUfvGokE7gOmMGLHUMvjqy3u5+H0H7gYCWNiD2XGxhVUocIohrV51PPc4Xak0/z/
	UfIB+UXW1fgq+aWiNlEOHRKjGpm2o7JQ26qLNwNpKMFRIBe0vsn34uQyekEshOaQysIQWWjOOno
	J/sU602O+VYIhg5e/qp7XT++4n9ndZKQ0k2DNkJbw6iLBXIqAWHxjDMwJBZ+kRKjYFzP4Lif7BH
	4YFM2nJOGoBZSAUP+B0GccwIS11pGzm2qlZJ2EZ7t5f/poJprrvlI+bPAuFuj4/HBZThtNXG0L+
	gOasmoV/cMagVcjXwQbuBagEeGx3
X-Received: by 2002:a05:6000:2b85:b0:4e3:1bc2:8021 with SMTP id ffacd0b85a97d-4e31bc28467mr317483f8f.18.1796921519953;
        Thu, 10 Dec 2026 08:51:59 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm14144993f8f.49.2026.12.10.08.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:51:59 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 17:56:02 +0100
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Saenz Julienne <nsaenz@kernel.org>,
	Stefan Wahren <wahrenst@gmx.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Dom Cobley <popcornmix@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 14/28] dmaengine: bcm2835: Use dma_map_resource() to
 translate slave addresses
Message-ID: <axrZor9T5cJXFo4D@apocalypse>
References: <20261127122236.4976-1-andrea.porta@suse.com>
 <20261127122236.4976-15-andrea.porta@suse.com>
 <axDmu8dLF1wQoSMi@SMW015318>
X-Mailing-List: dmaengine@vger.kernel.org
List-Id: <dmaengine.vger.kernel.org>
List-Post: <mailto:dmaengine@vger.kernel.org>
List-Help: <mailto:dmaengine+help@vger.kernel.org>
List-Subscribe: <mailto:dmaengine+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:dmaengine+unsubscribe@vger.kernel.org>
List-Owner: <mailto:dmaengine+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axDmu8dLF1wQoSMi@SMW015318>

Hi Frank,

On 21:49 Wed 02 Dec     , Frank Li wrote:
> On Fri, Nov 27, 2026 at 01:22:04PM +0100, Andrea della Porta wrote:
> > Slave addresses in struct dma_slave_config are CPU physical addresses
> > and it is up to the DMA controller driver to translate them into the
> > addresses it has to program into the hardware. The BCM2835 DMA driver
> > instead uses them verbatim, which only works because its clients pass
> > pre-translated bus addresses read straight from their DT node, bypassing
> > the bus translations described there.
> >
> > Translate the addresses with dma_map_resource(), which applies the
> > dma-ranges of the DMA controller since the conversion of
> > dma_map_resource() to dma_map_phys() with DMA_ATTR_MMIO, and map them
> > once in device_config() instead of at every prep call. Since the mapping
> > is done on behalf of the DMA controller, the source FIFO, which the
> > controller reads, is mapped DMA_TO_DEVICE and the destination FIFO,
> > which it writes, DMA_FROM_DEVICE. Clients such as the MMC driver
> > reconfigure the channel before every request, so the translation is kept
> > as long as the address does not change, and released when it does or
> > when the channel is freed.
> >
> > Existing device trees only describe the RAM in dma-ranges, so
> > dma_map_resource() would fail for any peripheral. Detect this case at
> > probe time, by looking for the controller registers themselves in the
> > dma-ranges of the closest ancestor bus, and fall back to reverting the
> > translation given by the ranges property of the parent bus, which is
> > how the VideoCore bus addresses of the peripherals have been derived so
> > far. Addresses not covered by those ranges are passed through, so that
> > clients still providing bus addresses keep working.
> >
> > The fallback translation is a platform callback, as different kinds of
> > channels see the peripherals at different addresses; implement the one
> > of the legacy channels.
> >
> > Link: https://lore.kernel.org/linux-arm-kernel/ee19a95d-fe1e-4f3f-bc81-bdef38475469@arm.com/
> > Link: https://lore.kernel.org/all/CAPY8ntByJYzSv0kTAc1kY0Dp=vwrzcA0oWiPpyg7x7_BQwGSnA@mail.gmail.com/
> > Signed-off-by: Andrea della Porta <andrea.porta@suse.com>
> > ---
> >  drivers/dma/bcm2835-dma.c | 192 +++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 187 insertions(+), 5 deletions(-)
> >
> > diff --git a/drivers/dma/bcm2835-dma.c b/drivers/dma/bcm2835-dma.c
> > index 44dab42d94c6..42ec9be7a8f7 100644
> > --- a/drivers/dma/bcm2835-dma.c
> > +++ b/drivers/dma/bcm2835-dma.c
> > @@ -31,6 +31,7 @@
> >  #include <linux/io.h>
> >  #include <linux/spinlock.h>
> >  #include <linux/of.h>
> > +#include <linux/of_address.h>
> >  #include <linux/of_dma.h>
> >
> >  #include <dt-bindings/dma/brcm,bcm2835-dma.h>
> > @@ -47,12 +48,15 @@
> >   * @zero_page: bus address of zero page (to detect transactions copying from
> >   *	zero page and avoid accessing memory if so)
> >   * @cfg: platform specific description of the DMA channels
> > + * @map_resource: the peripheral window is described by dma-ranges, so slave
> > + *	addresses can be translated with dma_map_resource()
> >   */
> >  struct bcm2835_dmadev {
> >  	struct dma_device ddev;
> >  	void __iomem *base;
> >  	dma_addr_t zero_page;
> >  	const struct bcm2835_dma_cfg *cfg;
> > +	bool map_resource;
> >  };
> >
> >  struct bcm_dma_cb {
> > @@ -74,10 +78,26 @@ struct bcm2835_cb_entry {
> >  	dma_addr_t paddr;
> >  };
> >
> > +/**
> > + * struct bcm2835_slave_addr - bus address of a slave FIFO
> > + * @phys: CPU physical address provided by the client
> > + * @addr: address as seen by the DMA controller
> > + * @size: size of the mapping
> > + * @mapped: @addr has been obtained from dma_map_resource()
> > + */
> > +struct bcm2835_slave_addr {
> > +	phys_addr_t phys;
> > +	dma_addr_t addr;
> > +	size_t size;
> > +	bool mapped;
> > +};
> > +
> >  struct bcm2835_chan {
> >  	struct virt_dma_chan vc;
> >
> >  	struct dma_slave_config	cfg;
> > +	struct bcm2835_slave_addr slave_src;
> > +	struct bcm2835_slave_addr slave_dst;
> >  	unsigned int dreq;
> >
> >  	int ch;
> > @@ -110,6 +130,8 @@ struct bcm2835_chan {
> >   * @read_addr: read the current memory side address of a channel
> >   * @cs_flags: per-channel flags for the CS register
> >   * @abort: stop and reset a channel
> > + * @legacy_bus_addr: translate a slave address for device trees which do not
> > + *	describe the peripheral window in dma-ranges
> >   */
> >  struct bcm2835_dma_cfg {
> >  	u32 cs_reg;
> > @@ -142,6 +164,8 @@ struct bcm2835_dma_cfg {
> >  				enum dma_transfer_direction direction);
> >  	u32 (*cs_flags)(struct bcm2835_chan *c);
> >  	void (*abort)(struct bcm2835_chan *c);
> > +
> > +	u64 (*legacy_bus_addr)(struct device *dev, phys_addr_t phys);
> >  };
> >
> >  struct bcm2835_desc {
> > @@ -783,11 +807,35 @@ static int bcm2835_dma_alloc_chan_resources(struct dma_chan *chan)
> >  			   c->irq_flags, "DMA IRQ", chan);
> >  }
> >
> > +static void bcm2835_dma_unmap_slave_addr(struct dma_chan *chan,
> > +					 struct bcm2835_slave_addr *sa,
> > +					 enum dma_data_direction dir)
> > +{
> > +	if (sa->mapped)
> > +		dma_unmap_resource(chan->device->dev, sa->addr, sa->size, dir, 0);
> > +
> > +	memset(sa, 0, sizeof(*sa));
> > +}
> > +
> > +/*
> > + * The slave FIFOs are mapped for the DMA controller, which reads from the
> > + * source FIFO (DMA_TO_DEVICE) and writes to the destination one
> > + * (DMA_FROM_DEVICE).
> > + */
> > +static void bcm2835_dma_unmap_slave_addrs(struct dma_chan *chan)
> > +{
> > +	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > +
> > +	bcm2835_dma_unmap_slave_addr(chan, &c->slave_src, DMA_TO_DEVICE);
> > +	bcm2835_dma_unmap_slave_addr(chan, &c->slave_dst, DMA_FROM_DEVICE);
> > +}
> > +
> >  static void bcm2835_dma_free_chan_resources(struct dma_chan *chan)
> >  {
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> >
> >  	vchan_free_chan_resources(&c->vc);
> > +	bcm2835_dma_unmap_slave_addrs(chan);
> >  	free_irq(c->irq_number, chan);
> >  	dma_pool_destroy(c->cb_pool);
> >
> > @@ -913,11 +961,11 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_slave_sg(
> >  	if (direction == DMA_DEV_TO_MEM) {
> >  		if (c->cfg.src_addr_width != DMA_SLAVE_BUSWIDTH_4_BYTES)
> >  			return NULL;
> > -		src = c->cfg.src_addr;
> > +		src = c->slave_src.addr;
> >  	} else {
> >  		if (c->cfg.dst_addr_width != DMA_SLAVE_BUSWIDTH_4_BYTES)
> >  			return NULL;
> > -		dst = c->cfg.dst_addr;
> > +		dst = c->slave_dst.addr;
> >  	}
> >
> >  	/* count frames in sg list */
> > @@ -975,12 +1023,12 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
> >  	if (direction == DMA_DEV_TO_MEM) {
> >  		if (c->cfg.src_addr_width != DMA_SLAVE_BUSWIDTH_4_BYTES)
> >  			return NULL;
> > -		src = c->cfg.src_addr;
> > +		src = c->slave_src.addr;
> >  		dst = buf_addr;
> >  	} else {
> >  		if (c->cfg.dst_addr_width != DMA_SLAVE_BUSWIDTH_4_BYTES)
> >  			return NULL;
> > -		dst = c->cfg.dst_addr;
> > +		dst = c->slave_dst.addr;
> >  		src = buf_addr;
> >  	}
> >
> > @@ -1007,10 +1055,93 @@ static struct dma_async_tx_descriptor *bcm2835_dma_prep_dma_cyclic(
> >  	return vchan_tx_prep(&c->vc, &d->vd, flags);
> >  }
> >
> > +/*
> > + * Device trees which do not describe the peripheral window in dma-ranges
> > + * are handled by assuming that the legacy DMA channels see the peripherals
> > + * at the same address as the bus they sit on, i.e. by reverting the
> > + * translation described by the ranges property of the parent bus. This is
> > + * how the VideoCore bus addresses have always been derived. Addresses which
> > + * are not CPU physical addresses of that bus are passed through unchanged,
> > + * as legacy clients used to provide bus addresses.
> > + */
> > +static u64 bcm2835_dma_legacy_bus_addr(struct device *dev, phys_addr_t phys)
> > +{
> > +	struct device_node *bus = of_get_parent(dev->of_node);
> > +	struct of_range_parser parser;
> > +	struct of_range range;
> > +	u64 addr = phys;
> > +
> > +	if (bus && !of_range_parser_init(&parser, bus)) {
> > +		for_each_of_range(&parser, &range) {
> > +			if (phys >= range.cpu_addr &&
> > +			    phys - range.cpu_addr < range.size) {
> > +				addr = range.bus_addr + (phys - range.cpu_addr);
> > +				break;
> > +			}
> > +		}
> > +	}
> > +
> > +	of_node_put(bus);
> > +
> > +	return addr;
> > +}
> > +
> > +static int bcm2835_dma_map_slave_addr(struct dma_chan *chan,
> > +				      struct bcm2835_slave_addr *sa,
> > +				      phys_addr_t phys,
> > +				      enum dma_slave_buswidth width,
> > +				      enum dma_data_direction dir)
> > +{
> > +	struct bcm2835_dmadev *od = to_bcm2835_dma_dev(chan->device);
> > +	struct device *dev = chan->device->dev;
> > +	size_t size = width ? width : DMA_SLAVE_BUSWIDTH_4_BYTES;
> > +
> > +	/*
> > +	 * Clients may reconfigure the channel before every transfer (e.g. the
> > +	 * MMC driver, which alternates between the configurations of the two
> > +	 * directions on a single channel, leaving the address of the unused
> > +	 * direction at 0): keep the current translation if the address did
> > +	 * not change, or if no address is given for this direction.
> > +	 */
> > +	if (!phys || (phys == sa->phys && size == sa->size))
> > +		return 0;
> > +
> > +	bcm2835_dma_unmap_slave_addr(chan, sa, dir);
> > +
> > +	if (!od->map_resource) {
> > +		sa->addr = od->cfg->legacy_bus_addr(dev, phys);
> > +	} else {
> > +		sa->addr = dma_map_resource(dev, phys, size, dir, 0);
> > +		if (dma_mapping_error(dev, sa->addr)) {
> > +			dev_err(dev, "failed to map slave address %pa\n", &phys);
> > +			sa->addr = 0;
> > +			return -EINVAL;
> > +		}
> > +
> > +		sa->mapped = true;
> > +	}
> > +
> > +	sa->phys = phys;
> > +	sa->size = size;
> > +
> > +	return 0;
> > +}
> > +
> >  static int bcm2835_dma_slave_config(struct dma_chan *chan,
> >  				    struct dma_slave_config *cfg)
> >  {
> >  	struct bcm2835_chan *c = to_bcm2835_dma_chan(chan);
> > +	int ret;
> > +
> > +	ret = bcm2835_dma_map_slave_addr(chan, &c->slave_src, cfg->src_addr,
> > +					 cfg->src_addr_width, DMA_TO_DEVICE);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = bcm2835_dma_map_slave_addr(chan, &c->slave_dst, cfg->dst_addr,
> > +					 cfg->dst_addr_width, DMA_FROM_DEVICE);
> > +	if (ret)
> > +		return ret;
> >
> >  	c->cfg = *cfg;
> >
> > @@ -1104,6 +1235,8 @@ static const struct bcm2835_dma_cfg bcm2835_data = {
> >  	.read_addr = bcm2835_dma_read_addr,
> >  	.cs_flags = bcm2835_dma_cs_flags,
> >  	.abort = bcm2835_dma_abort_chan,
> > +
> > +	.legacy_bus_addr = bcm2835_dma_legacy_bus_addr,
> >  };
> >
> >  static const struct of_device_id bcm2835_dma_of_match[] = {
> > @@ -1145,6 +1278,48 @@ static int bcm2835_dma_suspend_late(struct device *dev)
> >  	return 0;
> >  }
> >
> > +/*
> > + * The DMA controller registers sit in the same peripheral window as the
> > + * FIFOs of its clients, so the window is described by dma-ranges if and
> > + * only if the controller registers are.
> > + */
> > +static bool bcm2835_dma_mmio_in_dma_ranges(struct device *dev,
> > +					   phys_addr_t mmio)
> > +{
> > +	struct of_range_parser parser;
> > +	struct of_range range;
> > +	struct device_node *np;
> > +	bool found = false;
> > +
> > +	for (np = of_get_parent(dev->of_node); np; np = of_get_next_parent(np))
> > +		if (of_property_present(np, "dma-ranges"))
> > +			break;
> 
> Don't parse this standard property. suppose of_translate_dma_address() can
> match your require.

I don't think we can use of_translate_dma_address() here because it
translates from bus address to cpu address, while here we have the
opposite: a cpu address (the MMIO register of the dma controller) and
we want to verify whether there's a dma-ranges entry that maps it to
a bus address to verify that dma-ranges for peripherals is present.

Maybe what we can do to avoid that ugly parsing is leveraging dma_range_map
as it should've been already filled by the core code, with something
like this:

static bool bcm2835_dma_mmio_in_dma_ranges(struct device *dev, phys_addr_t mmio)
{
	const struct bus_dma_region *m;

	if (!dev->dma_range_map)
		return false;

	for (m = dev->dma_range_map; m->size; m++) {
	if (mmio >= m->cpu_start && mmio - m->cpu_start < m->size)
		return true;
	}

	return false;
}

I need to test it on real hw, though.

Would this approach work for you?

Many thanks,
Andrea

> 
> Frank
