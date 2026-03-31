import React, { useEffect, useState, useCallback, useRef } from "react";
import { Link } from "react-router-dom";
import { FontAwesomeIcon } from "@fortawesome/react-fontawesome";
import { faChevronLeft, faChevronRight } from "@fortawesome/free-solid-svg-icons";
import type { InteractiveDictionary } from "../store/interactiveDictionariesSlice";
import "./Carousel.scss";

const AUTO_PLAY_INTERVAL = 5000;

interface CarouselProps {
  items?: InteractiveDictionary[];
  autoPlay?: boolean;
}

function Carousel({ items = [], autoPlay = true }: CarouselProps) {
  const [currentSlide, setCurrentSlide] = useState(0);
  const [isPaused, setIsPaused] = useState(false);
  const [touchStart, setTouchStart] = useState<number | null>(null);
  const [touchEnd, setTouchEnd] = useState<number | null>(null);
  const containerRef = useRef<HTMLDivElement>(null);

  const totalSlides = items.length;
  const hasMultiple = totalSlides > 1;

  const [slidesPerView, setSlidesPerView] = useState(1);
  useEffect(() => {
    const update = () => {
      if (window.innerWidth >= 1025) setSlidesPerView(3);
      else if (window.innerWidth >= 769) setSlidesPerView(2);
      else setSlidesPerView(1);
    };
    update();
    window.addEventListener("resize", update);
    return () => window.removeEventListener("resize", update);
  }, []);

  const translateX = hasMultiple
    ? -(currentSlide * (100 / slidesPerView))
    : 0;

  const goToSlide = useCallback(
    (index: number) => {
      setCurrentSlide((totalSlides + index) % totalSlides);
    },
    [totalSlides]
  );

  const goPrev = useCallback(() => {
    goToSlide(currentSlide - 1);
  }, [currentSlide, goToSlide]);

  const goNext = useCallback(() => {
    goToSlide(currentSlide + 1);
  }, [currentSlide, goToSlide]);

  useEffect(() => {
    if (!autoPlay || isPaused || !hasMultiple) return;
    const timer = setInterval(goNext, AUTO_PLAY_INTERVAL);
    return () => clearInterval(timer);
  }, [autoPlay, isPaused, hasMultiple, goNext]);

  useEffect(() => {
    const handleKeyDown = (e: KeyboardEvent) => {
      if (!containerRef.current?.contains(document.activeElement)) return;
      if (e.key === "ArrowLeft") {
        e.preventDefault();
        goPrev();
      } else if (e.key === "ArrowRight") {
        e.preventDefault();
        goNext();
      }
    };
    window.addEventListener("keydown", handleKeyDown);
    return () => window.removeEventListener("keydown", handleKeyDown);
  }, [goPrev, goNext]);

  const handleTouchStart = (e: React.TouchEvent) => {
    setTouchEnd(null);
    setTouchStart(e.targetTouches[0].clientX);
  };

  const handleTouchMove = (e: React.TouchEvent) => {
    setTouchEnd(e.targetTouches[0].clientX);
  };

  const handleTouchEnd = () => {
    if (touchStart === null || touchEnd === null) return;
    const diff = touchStart - touchEnd;
    const minSwipe = 50;
    if (Math.abs(diff) > minSwipe) {
      diff > 0 ? goNext() : goPrev();
    }
    setTouchStart(null);
    setTouchEnd(null);
  };

  if (items.length === 0) return null;

  return (
    <div
      ref={containerRef}
      className="carousel-m3"
      role="region"
      aria-roledescription="carousel"
      aria-label="Карусель словарей"
      onMouseEnter={() => setIsPaused(true)}
      onMouseLeave={() => setIsPaused(false)}
    >
      <div
        className="carousel-m3__container"
        onTouchStart={handleTouchStart}
        onTouchMove={handleTouchMove}
        onTouchEnd={handleTouchEnd}
      >
        <div
          className="carousel-m3__track"
          aria-live="polite"
          style={{
            transform: `translateX(${translateX}%)`,
          }}
        >
          {items.map((item, index) => (
            <div
              key={`${item.id}-${index}`}
              className={`carousel-m3__slide ${
                index === currentSlide ? "carousel-m3__slide--active" : ""
              } ${index < currentSlide ? "carousel-m3__slide--prev" : ""} ${
                index > currentSlide ? "carousel-m3__slide--next" : ""
              }`}
              aria-hidden={index !== currentSlide}
            >
              <Link
                to="/interactivedictionary"
                state={{ dictionary: item }}
                className="carousel-m3__slide-link"
              >
                <img
                  src={"/img/" + item.image}
                  alt={item.name}
                  className="carousel-m3__slide-img"
                />
                <p className="carousel-m3__slide-title">{item.name}</p>
              </Link>
            </div>
          ))}
        </div>

        {hasMultiple && (
          <>
            <button
              type="button"
              className="carousel-m3__nav carousel-m3__nav--prev"
              onClick={goPrev}
              aria-label="Предыдущий слайд"
            >
              <FontAwesomeIcon icon={faChevronLeft} />
            </button>
            <button
              type="button"
              className="carousel-m3__nav carousel-m3__nav--next"
              onClick={goNext}
              aria-label="Следующий слайд"
            >
              <FontAwesomeIcon icon={faChevronRight} />
            </button>
          </>
        )}
      </div>

      {hasMultiple && (
        <div className="carousel-m3__dots" role="tablist" aria-label="Слайды">
          {items.map((_, index) => (
            <button
              key={index}
              type="button"
              role="tab"
              aria-selected={index === currentSlide}
              aria-label={`Слайд ${index + 1}`}
              className={`carousel-m3__dot ${
                index === currentSlide ? "carousel-m3__dot--active" : ""
              }`}
              onClick={() => goToSlide(index)}
            />
          ))}
        </div>
      )}

      {hasMultiple && autoPlay && (
        <div
          className="carousel-m3__progress"
          role="progressbar"
          aria-valuenow={currentSlide}
          aria-valuemin={0}
          aria-valuemax={totalSlides - 1}
          aria-label="Прогресс карусели"
        >
          <div
            className="carousel-m3__progress-fill"
            style={{
              width: `${((currentSlide + 1) / totalSlides) * 100}%`,
            }}
          />
        </div>
      )}
    </div>
  );
}

export default Carousel;
