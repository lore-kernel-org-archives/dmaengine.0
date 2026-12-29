Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798539788;
	b=mP0S4gbCQuTqwL6ymMqsRHEWqkYdlWPzNzRey7uvoIQy9UPSBFEfUaIQhMHGE8wB/+sO
	 ebYyo8I/qegyRdsC59KZenbgVnM8z1XZyYU8rhvOdmdN8It6sCrtbyOCEZLlqEZYY16ZW
	 5LJJVV8yjhhoXOsiNt7nWmHta3S6ILwGCA4CyBPaUZ9teOh1tiTFr1I9Kvjp0BS9p7U/a
	 FnzoaBOFJG+utV/t7R0AehREqt9/VOuylahvgbuH39bplPQEdxBSKjBFVwf3Ng6EzWlYx
	 RvRZVnlIQsJuPtoUwOYb000lDspYO8xXlVUtI/DtLPo9bHnmGRl1Y45WVTOkeH+OZhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539788;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=ymXo1eyDwvmAk5nw4C+7ao2MfNnCTvqsnBD12k16LJM=;
	b=I43xlPHgMl9Yz9D/4QU5u5TGU6WgcoqxgUaKqbAtibrzSm3gkPiScFTLbhjhECDpI/Sv
	 Bz+aMKZ8SrVIXvOQe5gNa3fyiodt10ht5LzH2LfKND9WRpOQymdFPGN4k3JpgC43pM+oF
	 eO9LxEf+0A/zg/haukLXZlvXFHAWpOmAR9mpr5iW9RTdayghwOeVc3s5Z9YBxVG23nkr1
	 boI0ljHXNL4mGW90WccIinQjbes7hzHIrQMZp7jgSS+AeQFr5ba1S2yxj2BeSTg5Q8pDP
	 FU61jz6irrPcQ/dGi8YGwl45QzEcb5KbjgEyqR+KWI9u/g4h2OpW2/BAQ+5HsCriWBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gPxUEEjr;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2EEC606A31F;
	Tue, 29 Dec 2026 10:23:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2EEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gPxUEEjr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798539788; x=1830075788;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ymXo1eyDwvmAk5nw4C+7ao2MfNnCTvqsnBD12k16LJM=;
  b=gPxUEEjr2ozVzd4KbLog1q+9kKtNEwddnVdgS0fXzP0D2bP8BzPneokN
   mEOJhWXOTiqjuTvZzJVf54LsK+iJpWzAJEZnQfH9pn42bEJqXmcwEGyGf
   2q6uwDXE9cUXkqT8LxsXlvOwPaNCPZQQbAExJ8d7Z9lQi7P42fQl/ipiH
   7Vbw63Wk17lr/g/yEL0BjKRlQQIgxzHnf2I3SowqyTisI3yhDHC84MYUO
   s2b5HJQlKYjMpjXkNkVZrbw5XdER//JyK0v6Pw8IJgMml1XEIgZ5IDyBn
   S34PyjyyH7MehhTUD9A3dmli0B+JO7XEzq+i8VXl8YWgUxWvqVJPJe2st
   A==;
X-CSE-ConnectionGUID: 0xXWyHg3QpGDGZt+YAUlLA==
X-CSE-MsgGUID: hRj8VUWtS6+z1mrMAKprZQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7472881"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7472881"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:23:07 -0800
X-CSE-ConnectionGUID: M/2TKQaXQX+onY6fDO/xrQ==
X-CSE-MsgGUID: 81nOBYy7Q4CqTsuUk9PHog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20760482"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.230])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 02:23:05 -0800
Date: Tue, 29 Dec 2026 12:23:03 +0200
From: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Hyeonseok Seong <gustjr7297@gmail.com>
Cc: vkoul@kernel.org, Frank.Li@kernel.org, djbw@kernel.org,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] dmaengine: dmatest: Fix rate calculation for long
 runtimes
Message-ID: <azOKB_Xdm5_vFCIp@ashevche-desk.local>
References: <20261224075123.546994-1-gustjr7297@gmail.com>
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
In-Reply-To: <20261224075123.546994-1-gustjr7297@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 24, 2026 at 07:51:23AM +0000, Hyeonseok Seong wrote:
> When runtime exceeds UINT_MAX microseconds, dmatest_persec()
> halves the runtime while doubling the numerator, inflating the
> calculated rate by approximately a factor of four per iteration.
> 
> For example, 4300000 tests over 4300000000 microseconds are
> reported as 4000 IOPS instead of 1000 IOPS.
> 
> Remove the scaling loop and use div64_u64() with the original
> 64-bit runtime. The fixed-point numerator fits in u64 for all
> possible unsigned int values.
> 
> The calculation is performed only when reporting the test
> summary, rather than for each DMA transfer.

> Verified the arithmetic with 14 userspace test cases and
> compiled dmatest.o for both arm64 and arm. No DMA hardware
> runtime testing was performed.

This paragraph should go to the comment block after the '---' line below.

> Fixes: 86727443a04f ("dmatest: add basic performance metrics")
> Signed-off-by: Hyeonseok Seong <gustjr7297@gmail.com>
> ---
> Changes in v2:
> - Remove the blank line between the Fixes and Signed-off-by tags.
> - Move the math64.h inclusion before module.h.
> - Rebuild dmatest.o for both arm64 and arm.
> 
> v1: https://lore.kernel.org/r/20261222165213.534173-1-gustjr7297@gmail.com/

With the above small change made,
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>

-- 
With Best Regards,
Andy Shevchenko


