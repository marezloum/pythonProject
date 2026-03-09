import React, { createContext, useContext, useState, useCallback } from "react";

type AuthModalContextType = {
  isOpen: boolean;
  showLogin: boolean;
  openAuthModal: (showLogin?: boolean) => void;
  closeAuthModal: () => void;
};

const AuthModalContext = createContext<AuthModalContextType | null>(null);

export function AuthModalProvider({ children }: { children: React.ReactNode }) {
  const [isOpen, setIsOpen] = useState(false);
  const [showLogin, setShowLogin] = useState(true);

  const openAuthModal = useCallback((showLoginForm = true) => {
    setShowLogin(showLoginForm);
    setIsOpen(true);
  }, []);

  const closeAuthModal = useCallback(() => {
    setIsOpen(false);
  }, []);

  return (
    <AuthModalContext.Provider
      value={{ isOpen, showLogin, openAuthModal, closeAuthModal }}
    >
      {children}
    </AuthModalContext.Provider>
  );
}

export function useAuthModal() {
  const ctx = useContext(AuthModalContext);
  return ctx;
}
