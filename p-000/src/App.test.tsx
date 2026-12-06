import { fireEvent, render, screen } from '@testing-library/react';
import App from './App';

describe('Halaman Halo LAB-01', () => {
  it('menambah angka counter menjadi 1 saat tombol +1 diklik', () => {
    render(<App />);

    expect(
      screen.getByRole('heading', { name: 'Halo, LAB-01!' }),
    ).toBeInTheDocument();

    const counter = screen.getByRole('status', { name: 'Nilai counter' });
    expect(counter).toHaveTextContent('0');

    fireEvent.click(screen.getByRole('button', { name: '+1' }));

    expect(counter).toHaveTextContent('1');
  });
});
